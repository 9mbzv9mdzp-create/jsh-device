using Communication.Configs;
using Communication.DataAnnotations;
using System;
using System.Net.Sockets;
using System.Text;
using System.Threading.Tasks;

namespace Communication.TCP
{
    [DependOn(typeof(TCPClientConfig))]
    public sealed class TCPClientComm : TCPBase
    {

        private Socket socket;
        private byte[] buffer = new byte[2048];
        /// <summary>
        /// Socket 非线程安全，上位机多线程读写时共用同一连接，必须串行化所有连接与读写操作
        /// </summary>
        private readonly object _sync = new object();
        private new TCPClientConfig Config => base.Config as TCPClientConfig;
        /// <summary>
        /// <see cref="UseAsync"/>为真，当连接成功之后，接收到服务器的消息后产生事件
        /// 
        /// </summary>
        public event Action<object, object> OnAsyncReceivedData;

        /// <summary>
        /// 使用异步
        /// <para>当为true之后，在连接之后则会自动监听来自服务端的回复，使用<see cref="OnAsyncReceivedData"/>监听来自服务端的信息</para>
        /// </summary>
        public bool UseAsync { get; set; } = false;
        public TCPClientComm() { }
        public TCPClientComm(TCPClientConfig config) : base(config)
        {
            // 配置优先：UseAsync 以 TCPClientConfig.UseAsync 为准，连接后即按该模式收发
            UseAsync = config.UseAsync;
        }
        public override bool IsConnected => socket != null && IsSocketConnected(socket);

        public override bool IsConnectIp => TryPing();

        /// <summary>
        /// 覆盖基类的 ICMP Ping 检查：以真实的 TCP 连接状态为准，
        /// 工控设备（扫码枪等）普遍禁用 ICMP，若按 ping 判定会导致连接正常却永远读写失败
        /// </summary>
        protected override bool TryPing() => socket != null && IsSocketConnected(socket);

        public override Result Connect()
        {
            lock (_sync)
            {
                if (socket != null && IsSocketConnected(socket))
                {
                    return GetReuslt($"{Config.IP}:{Config.Port}连接成功！", true);
                }

                try
                {
                    socket?.Close();
                    socket?.Dispose();
                    socket = new Socket(AddressFamily.InterNetwork, SocketType.Stream, ProtocolType.Tcp)
                    {
                        ReceiveTimeout = Config.ReceiveTimeOut,
                        SendTimeout = Config.SendTimeOut
                    };
                    buffer = new byte[Config.BufferSize];

                    // 控制连接超时，避免系统默认的数十秒阻塞
                    var connectTask = Task.Run(() => socket.Connect(Config.IP, Config.Port));
                    if (!connectTask.Wait(Config.ConnectTimeOut))
                    {
                        socket?.Close();
                        socket?.Dispose();
                        socket = null;
                        return GetReuslt($"{Config.IP}:{Config.Port}连接超时[{Config.ConnectTimeOut}ms]，请检查网络", false);
                    }

                    if (UseAsync)
                    {
                        socket.BeginReceive(buffer, 0, buffer.Length, SocketFlags.None, OnReceiveCallback, null);
                    }

                    return GetReuslt($"{Config.IP}:{Config.Port}连接成功！", socket.Connected);
                }
                catch (Exception ex)
                {
                    socket?.Close();
                    socket?.Dispose();
                    socket = null;
                    return GetReuslt($"{Config.IP}:{Config.Port}连接失败:{ex.Message}", false);
                }
            }
        }

        public override Result Disconnect()
        {
            lock (_sync)
            {
                try
                {
                    socket?.Close();
                    socket?.Dispose();
                }
                catch (Exception)
                {
                    // 关闭阶段的异常忽略，释放引用即可
                }
                finally
                {
                    socket = null;
                }
                return GetReuslt($"{Config.IP}:{Config.Port}断开连接");
            }
        }

        public override string Read() => Read(fb: null).Result?.ToString();
        public override string Read(string cmd)
        {
            var writeResult = Write(cmd);
            if (!writeResult.IsSuccess)
            {
                return null;
            }
            return Read();
        }
        /// <summary>
        /// 读取流上的字节数
        /// </summary>
        /// <param name="fb">空</param>
        /// <returns></returns>
        public override ResultFormat Read(ReadFormat fb = null)
        {
            lock (_sync)
            {
                // 未连接（或连接已断开）时自动连接，断线自愈
                if (socket == null || !CheckPingTimeout(out _))
                {
                    var connectResult = Connect();
                    if (!connectResult.IsSuccess)
                    {
                        return new ResultFormat()
                        {
                            IsSuccess = false,
                            Message = connectResult.Message,
                            ErrorCode = ErrorCode.SYSTEM_ERROR
                        };
                    }
                }

                for (int retry = 0; retry < 3; retry++)
                {
                    try
                    {
                        int bytesRead = socket.Receive(buffer);
                        if (bytesRead == 0)
                        {
                            // 对端关闭连接，释放后等下次读写自动重连
                            socket?.Close();
                            socket?.Dispose();
                            socket = null;
                            return new ResultFormat()
                            {
                                IsSuccess = false,
                                Message = $"{DeviceName}:连接已被对端关闭",
                                ErrorCode = ErrorCode.SYSTEM_ERROR
                            };
                        }

                        // 只解码实际收到的字节，避免把整个缓冲区的残留数据带进结果
                        string dataReceived = Decode(buffer, bytesRead);

                        return new ResultFormat()
                        {
                            Result = dataReceived,
                            IsSuccess = true,
                            ErrorCode = ErrorCode.SUCCESS
                        };
                    }
                    catch (Exception ex)
                    {
                        var reconnect = Connect();
                        if (!reconnect.IsSuccess || retry >= 2)
                        {
                            return new ResultFormat()
                            {
                                IsSuccess = false,
                                Message = $"{DeviceName}读取失败:{ex.Message}",
                                ErrorCode = ErrorCode.SYSTEM_ERROR
                            };
                        }
                    }
                }
                return new ResultFormat() { IsSuccess = false, Message = $"{DeviceName}读取超时！", ErrorCode = ErrorCode.SYSTEM_ERROR };
            }
        }
        public override Result Write(string value) => Write(new WriteFormat() { Address = value });
        public override Result Write(WriteFormat wf)
        {
            lock (_sync)
            {
                if (wf == null || wf.Address == null)
                {
                    return GetReuslt("传入空的写入内容", false);
                }

                // 未连接（或连接已断开）时自动连接，断线自愈
                if (socket == null || !CheckPingTimeout(out _))
                {
                    var connectResult = Connect();
                    if (!connectResult.IsSuccess)
                    {
                        return new Result()
                        {
                            IsSuccess = false,
                            Message = connectResult.Message,
                            ErrorCode = ErrorCode.SYSTEM_ERROR
                        };
                    }
                }

                for (int retry = 0; retry < 3; retry++)
                {
                    try
                    {
                        byte[] bytes = Encode(wf.Address);
                        if (Config.AutoLinefeed)
                        {
                            bytes = SpliceTwoByteArray(bytes, GetLineEndingBytes(Config.LineEnding));
                        }
                        socket.Send(bytes, 0, bytes.Length, SocketFlags.None);
                        return new Result() { Message = "写入成功", IsSuccess = true, ErrorCode = ErrorCode.SUCCESS };
                    }
                    catch (Exception ex)
                    {
                        var reconnect = Connect();
                        if (!reconnect.IsSuccess || retry >= 2)
                        {
                            return new Result()
                            {
                                IsSuccess = false,
                                Message = $"{DeviceName}写入失败:{ex.Message}",
                                ErrorCode = ErrorCode.SYSTEM_ERROR
                            };
                        }
                    }
                }
                return new Result() { IsSuccess = false, Message = $"{DeviceName}写入超时！", ErrorCode = ErrorCode.SYSTEM_ERROR };
            }
        }
        public static byte[] SpliceTwoByteArray(byte[] bytes1, byte[] bytes2)
        {
            if (bytes1 == null && bytes2 == null) return null;
            if (bytes1 == null) return bytes2;
            if (bytes2 == null) return bytes1;

            byte[] buffer = new byte[bytes1.Length + bytes2.Length];
            bytes1.CopyTo(buffer, 0);
            bytes2.CopyTo(buffer, bytes1.Length);
            return buffer;
        }

        /// <summary>
        /// 获取发送结尾符字节：0x0A = 换行符 \n；0x0D = 回车符 \r
        /// </summary>
        private static byte[] GetLineEndingBytes(LineEnding ending)
        {
            switch (ending)
            {
                case LineEnding.CR:
                    return new byte[] { 0x0D };
                case LineEnding.CRLF:
                    return new byte[] { 0x0D, 0x0A };
                case LineEnding.LF:
                default:
                    return new byte[] { 0x0A };
            }
        }

        /// <summary>
        /// 检测 Socket 是否真正处于连接状态（比 Connected 属性更可靠：
        /// Connected 只反映上次操作时的状态，对端关闭后不会立即变 false）
        /// <para>Poll 参数单位为微秒，1000 = 1ms，几乎不阻塞</para>
        /// </summary>
        private static bool IsSocketConnected(Socket s)
        {
            try
            {
                return !(s.Poll(1000, SelectMode.SelectRead) && s.Available == 0);
            }
            catch
            {
                return false;
            }
        }


        //-------------私有方法

        private byte[] Encode(string text)
        {
            switch (Config.EncodingType)
            {
                case EncodingType.ASCII:
                    return Encoding.ASCII.GetBytes(text);
                case EncodingType.UTF8:
                    return Encoding.UTF8.GetBytes(text);
                case EncodingType.Default:
                default:
                    return Encoding.Default.GetBytes(text);
            }
        }

        private string Decode(byte[] data, int count)
        {
            switch (Config.EncodingType)
            {
                case EncodingType.ASCII:
                    return Encoding.ASCII.GetString(data, 0, count);
                case EncodingType.UTF8:
                    return Encoding.UTF8.GetString(data, 0, count);
                case EncodingType.Default:
                default:
                    return Encoding.Default.GetString(data, 0, count);
            }
        }

        /// <summary>
        /// 读取回调
        /// </summary>
        /// <param name="asyncResult"></param>
        private void OnReceiveCallback(IAsyncResult asyncResult)
        {
            try
            {
                Socket s = socket;
                if (s == null) return;
                int bytesRead = s.EndReceive(asyncResult);
                if (bytesRead > 0)
                {
                    string dataReceived = Decode(buffer, bytesRead);
                    OnAsyncReceivedData?.Invoke(this, dataReceived);

                    // 复用同一 buffer 继续接收，避免反复分配；连接未变才继续监听
                    if (s == socket)
                    {
                        s.BeginReceive(buffer, 0, buffer.Length, SocketFlags.None, OnReceiveCallback, null);
                    }
                }
                // bytesRead == 0：对端关闭，停止接收，下次读写时自动重连
            }
            catch (SocketException)
            {
                // 连接断开/关闭，停止接收，下次读写时自动重连
            }
            catch (ObjectDisposedException)
            {
                // 主动 Disconnect 后回调仍触发，忽略
            }
        }

    }
}
