using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Communication.PLC
{
    /// <summary>
    /// 信号变化事件参数
    /// </summary>
    public class SignalChangedEventArgs : EventArgs
    {
        /// <summary>发生变化的信号点</summary>
        public SignalPoint Point { get; }

        /// <summary>新值</summary>
        public object NewValue { get; }

        /// <summary>旧值（首次读取时为 null）</summary>
        public object OldValue { get; }

        /// <summary>是否首次读取（初始值同步，业务可按需处理）</summary>
        public bool IsFirst { get; }

        /// <summary>
        /// 是否完全处理这一次触发
        /// </summary>
        public bool IsFinished { get; set; } = true;

        public SignalChangedEventArgs(SignalPoint point, object newValue, object oldValue, bool isFirst)
        {
            Point = point;
            NewValue = newValue;
            OldValue = oldValue;
            IsFirst = isFirst;
        }
    }

    /// <summary>
    /// 监控器错误事件参数（连续读取失败时触发）
    /// </summary>
    public class SignalMonitorErrorEventArgs : EventArgs
    {
        /// <summary>错误消息</summary>
        public string Message { get; }

        /// <summary>连续失败次数</summary>
        public int ErrorCount { get; }

        public SignalMonitorErrorEventArgs(string message, int errorCount)
        {
            Message = message;
            ErrorCount = errorCount;
        }
    }

    /// <summary>
    /// PLC DB 块信号监控器（事件驱动，替代轮询式信号处理）
    /// <para>
    /// 核心机制：
    /// 1. 按 DB 块分组，同块内信号按字节区间合并，一次通信读取整段字节，本地按类型/字节序解析——大幅减少通信次数；
    /// 2. 对比上次值检测变化，变化即触发事件；
    /// 3. 业务侧通过 <see cref="AddListener"/> 手动创建事件监听，无需主动轮询。
    /// </para>
    /// <para>
    /// 注意：西门子 DB 为大端（Big-Endian）存储；String 类型（S7 格式：2 字节头+字符）不参与区间合并，单独读取。
    /// </para>
    /// </summary>
    public class SignalMonitor : IDisposable
    {
        /// <summary>区间合并的间隙阈值（字节）：两个信号间距不超过该值则合并为一次读取</summary>
        private const int MergeGap = 8;

        /// <summary>连续读取失败多少次后触发 <see cref="ErrorOccurred"/></summary>
        private const int MaxErrorCount = 5;

        private readonly PLCBase _plc;
        private readonly object _lock = new object();
        private readonly List<KeyValuePair<SignalPoint, EventHandler<SignalChangedEventArgs>>> _listeners =
            new List<KeyValuePair<SignalPoint, EventHandler<SignalChangedEventArgs>>>();
        private Timer _timer;
        private volatile bool _running;
        private volatile bool _disposed;
        private int _errorCount;
        private CancellationTokenSource CTS { get; set; }
        /// <summary>连续读取失败事件（可订阅用于断线/异常提示）</summary>
        public event EventHandler<SignalMonitorErrorEventArgs> ErrorOccurred;

        /// <summary>当前是否运行中</summary>
        public bool IsRunning => _running;

        /// <summary>已注册的监听数量</summary>
        public int ListenerCount { get { lock (_lock) return _listeners.Count; } }

        /// <summary>
        /// 1 西门子 2 modbus
        /// </summary>
        private int plctype;

        /// <summary>
        /// 创建监控器
        /// </summary>
        /// <param name="plc">已连接的 PLC 通信对象（SiemensPLC / SchneiderPLC 等）</param>
        public SignalMonitor(PLCBase plc)
        {
            _plc = plc ?? throw new ArgumentNullException(nameof(plc));
            if (plc is SiemensPLC)
            {
                plctype = 1;
            }
            else if (plc is SchneiderPLC)
            {
                plctype = 2;
            }
            else
            {
                throw new Exception("未知PLC");
            }
            CTS = new CancellationTokenSource();
        }

        #region 监听管理（手动创建事件监听）

        /// <summary>
        /// 手动创建事件监听：注册信号点变化回调
        /// </summary>
        /// <param name="point">信号点（可由数据库 SignalConfig 映射生成）</param>
        /// <param name="handler">信号变化处理回调（首次读取也会触发，IsFirst=true）</param>
        public void AddListener(SignalPoint point, EventHandler<SignalChangedEventArgs> handler)
        {
            if (point == null) throw new ArgumentNullException(nameof(point));
            if (handler == null) throw new ArgumentNullException(nameof(handler));
            lock (_lock)
            {
                _listeners.Add(new KeyValuePair<SignalPoint, EventHandler<SignalChangedEventArgs>>(point, handler));
            }
        }

        /// <summary>移除指定信号点的监听</summary>
        public void RemoveListener(SignalPoint point)
        {
            if (point == null) return;
            lock (_lock)
            {
                _listeners.RemoveAll(l => ReferenceEquals(l.Key, point));
            }
        }

        /// <summary>清空全部监听（信号点缓存一并清除）</summary>
        public void ClearListeners()
        {
            lock (_lock)
            {
                _listeners.Clear();
            }
        }

        #endregion

        #region 启停

        /// <summary>
        /// 开始监控（事件驱动轮询封装：内部定时读取 DB 块并触发变化事件）
        /// </summary>
        /// <param name="intervalMs">读取间隔（毫秒），默认 200ms</param>
        public void Start(int intervalMs = 200)
        {
            if (_disposed) throw new ObjectDisposedException(nameof(SignalMonitor));
            lock (_lock)
            {
                if (_running) return;
                if (intervalMs < 10) intervalMs = 10;
                _running = true;
                _timer = new Timer(Tick, null, intervalMs, intervalMs);
            }
        }

        /// <summary>停止监控</summary>
        public void Stop()
        {
            lock (_lock)
            {
                 
                if (!_running) return;
                CTS.Cancel();
                CTS?.Dispose();
                _running = false;
                _timer?.Dispose();
                _timer = null;
            }
        }

        #endregion

        /// <summary>
        /// 手动触发一次读取（Start 之外可主动刷新，等价于一次定时 Tick）
        /// </summary>
        public void PollOnce()
        {
            if (!_running) return;
            Tick(null);
        }

        private void Tick(object state)
        {
            if (!_running || _disposed) return;

            lock (_lock)
            {
                if (_listeners.Count == 0) return;

                if (_plc == null || !_plc.IsConnected)
                {
                    OnReadError("PLC 未连接，无法读取信号");
                    return;
                }

                try
                {
                    // 按 DB 块分组 → 合并字节区间 → 一次读取
                    var groups = _listeners.Select(l => l.Key)
                        .GroupBy(p => p.DbNumber);

                    foreach (var group in groups)
                    {
                        var segments = MergeSegments(group);
                        foreach (var seg in segments)
                        {
                            ResultFormat read;
                            if (plctype == 1)
                            {
                                read = _plc.Read(new ReadFormat
                                {
                                    Address = $"DB{group.Key}.{seg.Start}",
                                    Length = (ushort)seg.Length,
                                    TypeCode = AddressType.Byte
                                });
                            }
                            else
                            {
                                read = _plc.Read(new ReadFormat
                                {
                                    Address = group.Key.ToString(),
                                    Length = (ushort)seg.Length,
                                    TypeCode = AddressType.Int16
                                });
                            }
                            if (!read.IsSuccess || read.Results == null)
                            {
                                OnReadError($"读取 DB{group.Key} 失败：{read.Message}");
                                continue;
                            }
                            if (plctype == 1)
                            {
                                var buffer = ToByteArray(read.Results);
                                if (buffer == null || buffer.Length < seg.Length) continue;

                                foreach (var point in seg.Points)
                                {
                                    var local = point.ByteOffset - seg.Start;
                                    if (local < 0 || local >= buffer.Length) continue;
                                    var value = SignalValueParser.Parse(buffer, local, point);
                                    CompareAndNotify(point, value);
                                }
                            }
                            else if (plctype == 2)
                            {
                                foreach (var point in seg.Points)
                                {
                                    CompareAndNotify(point, read.Results[0]);
                                }
                            }
                        }
                    }

                    // String 类型不参与区间合并，单独读取
                    foreach (var point in _listeners.Select(l => l.Key)
                        .Where(p => p.DataType == AddressType.String))
                    {
                        ResultFormat read;
                        if (plctype == 1)
                        {
                            read = _plc.Read(new ReadFormat
                            {
                                Address = point.Address,
                                Length = point.Length > 1 ? (ushort)point.Length : (ushort)0,
                                TypeCode = AddressType.String
                            });
                        }
                        else
                        {
                            read = _plc.Read(new ReadFormat
                            {
                                Address = point.Address,
                                Length = point.Length > 1 ? (ushort)point.Length : (ushort)0,
                                TypeCode = AddressType.String
                            });
                        }
                        if (!read.IsSuccess)
                        {
                            OnReadError($"读取 {point.Name}({point.Address}) 失败：{read.Message}");
                            continue;
                        }
                        var value = read.Result ?? (read.Results != null && read.Results.Count > 0 ? read.Results[0] : null);
                        CompareAndNotify(point, value);
                    }

                    _errorCount = 0;
                }
                catch (Exception ex)
                {
                    OnReadError($"监控读取异常：{ex.Message}");
                }
            }
        }

        /// <summary>
        /// 将同 DB 块信号按字节区间合并（间距 ≤ MergeGap 合并），返回合并后的读取段
        /// </summary>
        private static List<Segment> MergeSegments(IEnumerable<SignalPoint> points)
        {
            var ordered = points
                .Where(p => p.DataType != AddressType.String)
                .OrderBy(p => p.ByteOffset)
                .ToList();

            var segments = new List<Segment>();
            foreach (var p in ordered)
            {
                var start = p.ByteOffset;
                var end = start + p.ByteSize;

                if (segments.Count > 0)
                {
                    var last = segments[segments.Count - 1];
                    if (start <= last.End + MergeGap)
                    {
                        last.End = Math.Max(last.End, end);
                        last.Points.Add(p);
                        continue;
                    }
                }
                segments.Add(new Segment { Start = start, End = end, Points = new List<SignalPoint> { p } });
            }
            return segments;
        }

        private void CompareAndNotify(SignalPoint point, object value)
        {
            var old = point.LastValue;
            point.LastValue = value;

            var changed = !Equals(old, value);
            if (!changed) return;

            var handlers = _listeners.Where(l => ReferenceEquals(l.Key, point)).Select(x => x.Value).ToList();
            if (handlers == null || !handlers.Any()) return;


            try
            {
                foreach (var handler in handlers)
                {
                    Task.Run(() =>
                    {
                        var temp = new SignalChangedEventArgs(point, value, old, old == null);
                        handler(this, temp);
                        if (!temp.IsFinished)
                        {
                            point.LastValue = old;
                        }
                    }, CTS.Token);
                }
            }

            catch (Exception ex)
            {
                OnReadError($"信号[{point.Name}]事件处理异常：{ex.Message}");
                throw ex;
            }

        }

        private void OnReadError(string message)
        {
            var count = Interlocked.Increment(ref _errorCount);
            if (count == MaxErrorCount)
            {
                _errorCount = 0;
                var handler = ErrorOccurred;
                try
                {
                    handler?.Invoke(this, new SignalMonitorErrorEventArgs(message, count));
                }
                catch { }
            }
        }

        private static byte[] ToByteArray(System.Collections.IList results)
        {
            if (results == null || results.Count == 0) return null;
            var buf = new byte[results.Count];
            for (var i = 0; i < results.Count; i++)
            {
                if (results[i] is byte b) buf[i] = b;
                else return null;
            }
            return buf;
        }

        /// <summary>合并后的读取段</summary>
        private class Segment
        {
            public int Start { get; set; }
            public int End { get; set; }
            public List<SignalPoint> Points { get; set; } = new List<SignalPoint>();
            public int Length => End - Start;
        }

        public void Dispose()
        {
            if (_disposed) return;
            _disposed = true;
            Stop();
            lock (_lock) _listeners.Clear();
        }
    }

    /// <summary>
    /// 西门子 DB 字节流本地解析（Big-Endian 大端字节序，与 S7.Net 读取语义一致）
    /// </summary>
    internal static class SignalValueParser
    {
        /// <summary>
        /// 从 DB 块字节流解析信号值（支持单值与数组）
        /// </summary>
        /// <param name="buffer">DB 块合并读取的字节数组</param>
        /// <param name="offset">信号起始字节在 buffer 内的偏移</param>
        /// <param name="point">信号点（数据类型/位偏移/长度）</param>
        public static object Parse(byte[] buffer, int offset, SignalPoint point)
        {
            var t = point.DataType;
            var length = Math.Max(1, point.Length);

            if (t == AddressType.Boolean)
            {
                return point.BitOffset >= 0
                    ? (buffer[offset] & (1 << point.BitOffset)) != 0
                    : buffer[offset] != 0;
            }

            // 数组：返回对应类型数组
            if (length > 1)
            {
                return ParseArray(buffer, offset, point);
            }

            switch (t)
            {
                case AddressType.Byte: return buffer[offset];
                case AddressType.Int16: return (short)((buffer[offset] << 8) | buffer[offset + 1]);
                case AddressType.UInt16: return (ushort)((buffer[offset] << 8) | buffer[offset + 1]);
                case AddressType.Int32: return (int)ToUInt32(buffer, offset);
                case AddressType.UInt32: return ToUInt32(buffer, offset);
                case AddressType.Int64: return (long)ToUInt64(buffer, offset);
                case AddressType.UInt64: return ToUInt64(buffer, offset);
                case AddressType.Single: return BitConverter.ToSingle(BitConverter.GetBytes(ToUInt32(buffer, offset)), 0);
                case AddressType.Double: return BitConverter.ToDouble(BitConverter.GetBytes(ToUInt64(buffer, offset)), 0);
                default: return null;
            }
        }

        private static object ParseArray(byte[] buffer, int offset, SignalPoint point)
        {
            var length = point.Length;
            switch (point.DataType)
            {
                case AddressType.Byte:
                    var bytes = new byte[length];
                    Array.Copy(buffer, offset, bytes, 0, length);
                    return bytes;
                case AddressType.Int16:
                    var i16 = new short[length];
                    for (var i = 0; i < length; i++) i16[i] = (short)((buffer[offset + i * 2] << 8) | buffer[offset + i * 2 + 1]);
                    return i16;
                case AddressType.UInt16:
                    var u16 = new ushort[length];
                    for (var i = 0; i < length; i++) u16[i] = (ushort)((buffer[offset + i * 2] << 8) | buffer[offset + i * 2 + 1]);
                    return u16;
                case AddressType.Int32:
                    var i32 = new int[length];
                    for (var i = 0; i < length; i++) i32[i] = (int)ToUInt32(buffer, offset + i * 4);
                    return i32;
                case AddressType.UInt32:
                    var u32 = new uint[length];
                    for (var i = 0; i < length; i++) u32[i] = ToUInt32(buffer, offset + i * 4);
                    return u32;
                case AddressType.Int64:
                    var i64 = new long[length];
                    for (var i = 0; i < length; i++) i64[i] = (long)ToUInt64(buffer, offset + i * 8);
                    return i64;
                case AddressType.UInt64:
                    var u64 = new ulong[length];
                    for (var i = 0; i < length; i++) u64[i] = ToUInt64(buffer, offset + i * 8);
                    return u64;
                case AddressType.Single:
                    var f = new float[length];
                    for (var i = 0; i < length; i++) f[i] = BitConverter.ToSingle(BitConverter.GetBytes(ToUInt32(buffer, offset + i * 4)), 0);
                    return f;
                case AddressType.Double:
                    var d = new double[length];
                    for (var i = 0; i < length; i++) d[i] = BitConverter.ToDouble(BitConverter.GetBytes(ToUInt64(buffer, offset + i * 8)), 0);
                    return d;
                default: return null;
            }
        }

        private static uint ToUInt32(byte[] b, int o)
        {
            return ((uint)b[o] << 24) | ((uint)b[o + 1] << 16) | ((uint)b[o + 2] << 8) | b[o + 3];
        }

        private static ulong ToUInt64(byte[] b, int o)
        {
            return ((ulong)ToUInt32(b, o) << 32) | ToUInt32(b, o + 4);
        }
    }
}
