using Communication.Configs;
using Communication.DataAnnotations;
using S7.Net;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Threading.Tasks;

namespace Communication.PLC
{
    [DependOn(typeof(SiemensConfig))]
    public sealed class SiemensPLC : PLCBase
    {
        private Plc s7;
        /// <summary>
        /// S7.Net 的 Plc 不是线程安全的，上位机多线程轮询/写入时共用同一连接，
        /// 必须串行化所有连接与读写操作
        /// </summary>
        private readonly object _sync = new object();

        public SiemensPLC() { }
        public SiemensPLC(SiemensConfig config) : base(config)
        {

        }

        public override bool IsConnected => s7?.IsConnected ?? false;
        private new SiemensConfig Config => base.Config as SiemensConfig;

        /// <summary>
        /// 覆盖基类的 ICMP Ping 检查：Siemens 链路以真实的 S7 连接状态为准。
        /// 工业现场 PLC 普遍禁用 ICMP，若按 ping 判定会导致连接正常却永远读写失败
        /// </summary>
        protected override bool TryPing() => s7 != null && s7.IsConnected;

        public override Result Connect()
        {
            lock (_sync)
            {
                Result result = new Result();
                try
                {
                    s7?.Close();
                    s7 = new Plc(Config.SiemensCPU, Config.IP, Config.Port, Config.Rack, Config.Slot)
                    {
                        WriteTimeout = Config.ConnectTimeOut,
                        ReadTimeout = Config.ReceiveTimeOut,
                    };
                    // S7.Net 0.20 没有 ConnectTimeout 属性，用任务等待方式控制连接超时
                    var openTask = Task.Run(() => s7.Open());
                    if (!openTask.Wait(Config.ConnectTimeOut))
                    {
                        result.IsSuccess = false;
                        result.Message = $"连接超时[{Config.ConnectTimeOut}ms]，请检查IP[{Config.IP}]、端口[{Config.Port}]、机架[{Config.Rack}]、槽号[{Config.Slot}]";
                        s7?.Close();
                        s7 = null;
                        return GetReuslt($"{Config.IP}:{Config.Port}，{result.Message}", false);
                    }
                    result.Message = "连接成功！";
                    result.IsSuccess = true;
                }
                catch (Exception ex)
                {
                    s7 = null;
                    result.IsSuccess = false;
                    result.Message = ex.Message;
                }
                return GetReuslt($"{Config.IP}:{Config.Port}，{(result.IsSuccess ? "连接成功!" : result.Message)}", result.IsSuccess);
            }
        }

        public override Result Disconnect()
        {
            lock (_sync)
            {
                try
                {
                    s7?.Close();
                }
                catch (Exception)
                {
                    // 关闭阶段的异常忽略，释放引用即可
                }
                finally
                {
                    s7 = null;
                }
                return GetReuslt($"{Config.IP}:{Config.Port}断开连接");
            }
        }

        public override ResultFormat Read(ReadFormat fb)
        {
            lock (_sync)
            {
                if (fb == null)
                {
                    return new ResultFormat()
                    {
                        IsSuccess = false,
                        Message = $"{DeviceName}:传入空的读取格式",
                        ErrorCode = ErrorCode.CONFIG_ERROR
                    };
                }

                // 未连接（或连接已断开）时自动连接，断线自愈
                if (s7 == null || !CheckPingTimeout(out _))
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

                ushort length = fb.Length == 0 ? (ushort)1 : fb.Length;

                for (int retry = 0; retry < 3; retry++)
                {
                    try
                    {
                        switch (fb.TypeCode)
                        {
                            case AddressType.Boolean:
                                var readBool = s7.ReadBool(fb.Address);
                                return BuildReadResult(fb, readBool.Content, null, readBool.Message, readBool.IsSuccess);

                            case AddressType.Byte:
                                var readByte = s7.ReadByte(fb.Address, length);
                                if (readByte.Content == null)
                                {
                                    readByte.Content = new byte[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readByte.Content[0] : (object)0, length > 1 ? readByte.Content : null, readByte.Message, readByte.IsSuccess);

                            case AddressType.Int16:
                                var readInt16 = s7.ReadInt16(fb.Address, length);
                                if (readInt16.Content == null)
                                {
                                    readInt16.Content = new short[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readInt16.Content[0] : (object)0, length > 1 ? readInt16.Content : null, readInt16.Message, readInt16.IsSuccess);

                            case AddressType.UInt16:
                                var readUInt16 = s7.ReadUInt16(fb.Address, length);
                                if (readUInt16.Content == null)
                                {
                                    readUInt16.Content = new ushort[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readUInt16.Content[0] : (object)0, length > 1 ? readUInt16.Content : null, readUInt16.Message, readUInt16.IsSuccess);

                            case AddressType.Int32:
                                var readInt32 = s7.ReadInt32(fb.Address, length);
                                if (readInt32.Content == null)
                                {
                                    readInt32.Content = new int[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readInt32.Content[0] : (object)0, length > 1 ? readInt32.Content : null, readInt32.Message, readInt32.IsSuccess);

                            case AddressType.UInt32:
                                var readUInt32 = s7.ReadUInt32(fb.Address, length);
                                if (readUInt32.Content == null)
                                {
                                    readUInt32.Content = new uint[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readUInt32.Content[0] : (object)0, length > 1 ? readUInt32.Content : null, readUInt32.Message, readUInt32.IsSuccess);

                            case AddressType.Int64:
                                var readInt64 = s7.ReadInt64(fb.Address, length);
                                if (readInt64.Content == null)
                                {
                                    readInt64.Content = new long[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readInt64.Content[0] : (object)0, length > 1 ? readInt64.Content : null, readInt64.Message, readInt64.IsSuccess);

                            case AddressType.UInt64:
                                var readUInt64 = s7.ReadUInt64(fb.Address, length);
                                if (readUInt64.Content == null)
                                {
                                    readUInt64.Content = new ulong[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readUInt64.Content[0] : (object)0, length > 1 ? readUInt64.Content : null, readUInt64.Message, readUInt64.IsSuccess);

                            case AddressType.Single:
                                var readFloat = s7.ReadFloat(fb.Address, length);
                                if (readFloat.Content == null)
                                {
                                    readFloat.Content = new float[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readFloat.Content[0] : (object)0, length > 1 ? readFloat.Content : null, readFloat.Message, readFloat.IsSuccess);

                            case AddressType.Double:
                                var readDouble = s7.ReadDouble(fb.Address, length);
                                if (readDouble.Content == null)
                                {
                                    readDouble.Content = new double[] { 0 };
                                }
                                return BuildReadResult(fb, length == 1 ? (object)readDouble.Content[0] : (object)0, length > 1 ? readDouble.Content : null, readDouble.Message, readDouble.IsSuccess);

                            case AddressType.String:
                                if (length == 1)
                                {
                                    var readStr = s7.ReadString(fb.Address);
                                    return BuildReadResult(fb, readStr.Content, null, readStr.Message, readStr.IsSuccess);
                                }
                                var readStrArr = s7.ReadString(fb.Address, length);
                                return BuildReadResult(fb, null, readStrArr.Content, readStrArr.Message, readStrArr.IsSuccess);

                            default:
                                return new ResultFormat()
                                {
                                    IsSuccess = false,
                                    Message = $"不支持的类型[{fb.TypeCode}]",
                                    ErrorCode = ErrorCode.CONFIG_ERROR
                                };
                        }
                    }
                    catch (Exception ex)
                    {
                        var reconnect = Connect();
                        if (!reconnect.IsSuccess || retry >= 2)
                        {
                            return new ResultFormat()
                            {
                                IsSuccess = false,
                                Message = $"{DeviceName}读取[{fb.Address}]失败:{ex.Message}",
                                ErrorCode = ErrorCode.SYSTEM_ERROR
                            };
                        }
                    }
                }
                return new ResultFormat() { IsSuccess = false, Message = $"{DeviceName}读取[{fb.Address}]超时！", ErrorCode = ErrorCode.SYSTEM_ERROR };
            }
        }

        public override Result Write(WriteFormat wf)
        {
            lock (_sync)
            {
                if (wf == null)
                {
                    return new Result()
                    {
                        IsSuccess = false,
                        Message = $"{DeviceName}:传入空的写入格式",
                        ErrorCode = ErrorCode.CONFIG_ERROR
                    };
                }

                // 未连接（或连接已断开）时自动连接，断线自愈
                if (s7 == null || !CheckPingTimeout(out _))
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
                        Result or;
                        switch (wf.TypeCode)
                        {
                            case AddressType.Boolean:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var boolValues = ConvertBoolValues(wf.Values);
                                    if (boolValues.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(bool), boolValues,
                                        () => s7.Write<bool>(wf.Address, boolValues),
                                        () => s7.ReadBool(wf.Address, boolValues.Length).Content ?? new bool[0]);
                                }
                                else
                                {
                                    if (!TryConvertBool(wf.Value, out bool boolValue))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, boolValue, null,
                                        () => s7.Write<bool>(wf.Address, boolValue),
                                        () => new bool[] { s7.ReadBool(wf.Address).Content });
                                }
                                break;

                            case AddressType.Byte:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var byteValues = ConvertValues<byte>(wf.Values);
                                    if (byteValues.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(byte), byteValues,
                                        () => s7.Write<byte>(wf.Address, byteValues),
                                        () => s7.ReadByte(wf.Address, byteValues.Length).Content ?? new byte[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out byte byteValue))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, byteValue, null,
                                        () => s7.Write<byte>(wf.Address, byteValue),
                                        () => new byte[] { s7.ReadByte(wf.Address).Content });
                                }
                                break;

                            case AddressType.Int16:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var int16Values = ConvertValues<short>(wf.Values);
                                    if (int16Values.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(short), int16Values,
                                        () => s7.Write<short>(wf.Address, int16Values),
                                        () => s7.ReadInt16(wf.Address, int16Values.Length).Content ?? new short[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out short int16Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, int16Value, null,
                                        () => s7.Write<short>(wf.Address, int16Value),
                                        () => new short[] { s7.ReadInt16(wf.Address).Content });
                                }
                                break;

                            case AddressType.UInt16:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var uint16Values = ConvertValues<ushort>(wf.Values);
                                    if (uint16Values.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(ushort), uint16Values,
                                        () => s7.Write<ushort>(wf.Address, uint16Values),
                                        () => s7.ReadUInt16(wf.Address, uint16Values.Length).Content ?? new ushort[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out ushort uint16Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, uint16Value, null,
                                        () => s7.Write<ushort>(wf.Address, uint16Value),
                                        () => new ushort[] { s7.ReadUInt16(wf.Address).Content });
                                }
                                break;

                            case AddressType.Int32:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var int32Values = ConvertValues<int>(wf.Values);
                                    if (int32Values.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(int), int32Values,
                                        () => s7.Write<int>(wf.Address, int32Values),
                                        () => s7.ReadInt32(wf.Address, int32Values.Length).Content ?? new int[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out int int32Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, int32Value, null,
                                        () => s7.Write<int>(wf.Address, int32Value),
                                        () => new int[] { s7.ReadInt32(wf.Address).Content });
                                }
                                break;

                            case AddressType.UInt32:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var uint32Values = ConvertValues<uint>(wf.Values);
                                    if (uint32Values.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(uint), uint32Values,
                                        () => s7.Write<uint>(wf.Address, uint32Values),
                                        () => s7.ReadUInt32(wf.Address, uint32Values.Length).Content ?? new uint[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out uint uint32Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, uint32Value, null,
                                        () => s7.Write<uint>(wf.Address, uint32Value),
                                        () => new uint[] { s7.ReadUInt32(wf.Address).Content });
                                }
                                break;

                            case AddressType.Int64:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var int64Values = ConvertValues<long>(wf.Values);
                                    if (int64Values.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(long), int64Values,
                                        () => s7.Write<long>(wf.Address, int64Values),
                                        () => s7.ReadInt64(wf.Address, int64Values.Length).Content ?? new long[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out long int64Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, int64Value, null,
                                        () => s7.Write<long>(wf.Address, int64Value),
                                        () => new long[] { s7.ReadInt64(wf.Address).Content });
                                }
                                break;

                            case AddressType.UInt64:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var uint64Values = ConvertValues<ulong>(wf.Values);
                                    if (uint64Values.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(ulong), uint64Values,
                                        () => s7.Write<ulong>(wf.Address, uint64Values),
                                        () => s7.ReadUInt64(wf.Address, uint64Values.Length).Content ?? new ulong[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out ulong uint64Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, uint64Value, null,
                                        () => s7.Write<ulong>(wf.Address, uint64Value),
                                        () => new ulong[] { s7.ReadUInt64(wf.Address).Content });
                                }
                                break;

                            case AddressType.Single:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var floatValues = ConvertValues<float>(wf.Values);
                                    if (floatValues.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(float), floatValues,
                                        () => s7.Write<float>(wf.Address, floatValues),
                                        () => s7.ReadFloat(wf.Address, floatValues.Length).Content ?? new float[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out float floatValue))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, floatValue, null,
                                        () => s7.Write<float>(wf.Address, floatValue),
                                        () => new float[] { s7.ReadFloat(wf.Address).Content });
                                }
                                break;

                            case AddressType.Double:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var doubleValues = ConvertValues<double>(wf.Values);
                                    if (doubleValues.Length == 0)
                                    {
                                        or = Fail($"[{wf.Address}]写入数组转换失败");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, default(double), doubleValues,
                                        () => s7.Write<double>(wf.Address, doubleValues),
                                        () => s7.ReadDouble(wf.Address, doubleValues.Length).Content ?? new double[0]);
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out double doubleValue))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, doubleValue, null,
                                        () => s7.Write<double>(wf.Address, doubleValue),
                                        () => new double[] { s7.ReadDouble(wf.Address).Content });
                                }
                                break;

                            case AddressType.String:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var strValues = wf.Values.Cast<object>().Select(x => x?.ToString()).ToArray();
                                    var joined = string.Join(",", strValues);
                                    or = WriteWithCheck(wf.Address, joined, null,
                                        () => s7.Write<string>(wf.Address, joined),
                                        () => new string[] { s7.ReadString(wf.Address).Content });
                                }
                                else
                                {
                                    if (wf.Value == null)
                                    {
                                        or = Fail("写入数据为空");
                                        break;
                                    }
                                    var strValue = wf.Value.ToString();
                                    or = WriteWithCheck(wf.Address, strValue, null,
                                        () => s7.Write<string>(wf.Address, strValue),
                                        () => new string[] { s7.ReadString(wf.Address).Content });
                                }
                                break;

                            default:
                                or = new Result() { IsSuccess = false, Message = "错误的类型!", ErrorCode = ErrorCode.CONFIG_ERROR };
                                break;
                        }
                        return GetReuslt(or.Message, or.IsSuccess);
                    }
                    catch (Exception ex)
                    {
                        var reconnect = Connect();
                        if (!reconnect.IsSuccess || retry >= 2)
                        {
                            return new Result()
                            {
                                IsSuccess = false,
                                Message = $"{DeviceName}写入[{wf.Address}]失败:{ex.Message}",
                                ErrorCode = ErrorCode.SYSTEM_ERROR
                            };
                        }
                    }
                }
                return new Result() { IsSuccess = false, Message = $"{DeviceName}写入[{wf.Address}]超时！", ErrorCode = ErrorCode.SYSTEM_ERROR };
            }
        }

        #region 私有辅助

        private static ResultFormat BuildReadResult(ReadFormat fb, object result, IList results, string message, bool isSuccess)
        {
            return new ResultFormat()
            {
                TypeCode = fb.TypeCode,
                Result = result,
                Results = results,
                Message = message,
                IsSuccess = isSuccess,
                ErrorCode = isSuccess ? ErrorCode.SUCCESS : ErrorCode.SYSTEM_ERROR
            };
        }

        private static Result Fail(string msg) => new Result() { IsSuccess = false, Message = msg, ErrorCode = ErrorCode.SYSTEM_ERROR };

        /// <summary>
        /// 把写入集合元素统一转换为目标类型（容忍 int/string 等源类型，避免 OfType 静默过滤导致写空数组）
        /// </summary>
        private static T[] ConvertValues<T>(IList values) where T : struct
        {
            var list = new List<T>();
            if (values == null) return list.ToArray();
            foreach (var v in values)
            {
                if (TryConvertValue(v, out T t)) list.Add(t);
            }
            return list.ToArray();
        }

        private static bool TryConvertValue<T>(object value, out T result) where T : struct
        {
            result = default(T);
            if (value == null) return false;
            if (value is T)
            {
                result = (T)value;
                return true;
            }
            try
            {
                result = (T)Convert.ChangeType(value, typeof(T), CultureInfo.InvariantCulture);
                return true;
            }
            catch
            {
                return false;
            }
        }

        private static bool[] ConvertBoolValues(IList values)
        {
            var list = new List<bool>();
            if (values == null) return list.ToArray();
            foreach (var v in values)
            {
                if (TryConvertBool(v, out bool b)) list.Add(b);
            }
            return list.ToArray();
        }

        private static bool TryConvertBool(object value, out bool result)
        {
            result = false;
            if (value == null) return false;
            if (value is bool)
            {
                result = (bool)value;
                return true;
            }
            if (value is string str)
            {
                if (bool.TryParse(str, out result)) return true;
                if (str == "1") { result = true; return true; }
                if (str == "0") { result = false; return true; }
                return false;
            }
            try
            {
                result = Convert.ToInt32(value, CultureInfo.InvariantCulture) != 0;
                return true;
            }
            catch
            {
                return false;
            }
        }

        /// <summary>
        /// 写入后回读校验，不一致时重复写入（Config.CheckWrite 开启时生效，适用于所有写入类型）。
        /// 修正原实现中 checkOk 永不置真、错误消息引用错误字段、数组长度不一致越界等问题
        /// </summary>
        private Result WriteWithCheck<T>(string address, T single, T[] values, Func<Result> write, Func<T[]> readBack)
            where T : IEquatable<T>
        {
            Result or = write();
            if (!Config.CheckWrite || !or.IsSuccess) return or;

            int maxRetry = Math.Max(1, Config.RewriteCount);
            int retried = 0;
            bool ok = ValuesEqual(readBack(), single, values);
            while (!ok && retried < maxRetry)
            {
                retried++;
                or = write();
                ok = ValuesEqual(readBack(), single, values);
            }
            if (!ok)
            {
                return new Result()
                {
                    IsSuccess = false,
                    ErrorCode = ErrorCode.SYSTEM_ERROR,
                    Message = $"写入值与读取值不一致，地址[{address}]，重复写入{retried}次后仍失败"
                };
            }
            return or;
        }

        private static bool ValuesEqual<T>(T[] readed, T single, T[] values) where T : IEquatable<T>
        {
            if (readed == null || readed.Length == 0) return false;
            if (values != null && values.Length > 0)
            {
                if (readed.Length < values.Length) return false;
                for (int i = 0; i < values.Length; i++)
                {
                    if (!readed[i].Equals(values[i])) return false;
                }
                return true;
            }
            return readed[0].Equals(single);
        }

        #endregion
    }
}
