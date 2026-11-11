using Communication.Configs;
using Communication.DataAnnotations;
using NModbus;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Net.Sockets;
using System.Text;
using System.Threading.Tasks;

namespace Communication.PLC
{
    [DependOn(typeof(ModelbusConfig))]
    public sealed class SchneiderPLC : PLCBase
    {
        private TcpClient tcpClient;
        private byte _slaveId;
        private IModbusMaster _modbusMaster;
        private readonly ModbusFactory factory = new ModbusFactory();
        /// <summary>
        /// NModbus 的 IModbusMaster 不是线程安全的，上位机多线程轮询/写入时共用同一连接，
        /// 必须串行化所有连接与读写操作
        /// </summary>
        private readonly object _lock = new object();
        private new ModelbusConfig Config => base.Config as ModelbusConfig;

        public SchneiderPLC() { }
        public SchneiderPLC(ModelbusConfig config) : base(config)
        {

        }

        /// <summary>
        /// 覆盖基类的 ICMP Ping 检查：Modbus 链路以真实的 TCP 连接状态为准，
        /// 避免设备禁用 ICMP 时被误判为网络不通
        /// </summary>
        protected override bool TryPing() => tcpClient != null && tcpClient.Connected;

        public override Result Connect()
        {
            lock (_lock)
            {
                try
                {
                    _slaveId = Config.Station;
                    tcpClient?.Close();
                    tcpClient?.Dispose();
                    if (Config.ConnectTimeOut < 1000)
                    {
                        Config.ConnectTimeOut = 1000;
                    }
                    tcpClient = new TcpClient()
                    {
                        SendTimeout = Config.ConnectTimeOut,
                        ReceiveTimeout = Config.ReceiveTimeOut,
                    };
                    var connectTask = Task.Run(() => tcpClient.Connect(Config.IP, Config.Port));
                    if (!connectTask.Wait(Config.ConnectTimeOut))
                    {
                        tcpClient?.Dispose();
                        tcpClient = null;
                        return GetReuslt($"{Config.IP}:{Config.Port}，连接超时，请检查网络,[{Config.ConnectTimeOut}]", false);
                    }
                    _modbusMaster = factory.CreateMaster(tcpClient);
                    return GetReuslt($"{Config.IP}:{Config.Port}，连接成功!", true);
                }
                catch (Exception ex)
                {
                    tcpClient?.Dispose();
                    tcpClient = null;
                    return GetReuslt($"{Config.IP}:{Config.Port}，连接失败:{ex.Message}", false);
                }
            }
        }

        public override Result Disconnect()
        {
            lock (_lock)
            {
                try
                {
                    _modbusMaster?.Dispose();
                    tcpClient?.Dispose();
                }
                catch (Exception)
                {

                }
                finally
                {
                    _modbusMaster = null;
                    tcpClient = null;
                }

                return GetReuslt($"{Config.IP}:{Config.Port}断开连接");
            }
        }

        public override ResultFormat Read(ReadFormat fb)
        {
            lock (_lock)
            {
                if (fb == null)
                {
                    return new ResultFormat()
                    {
                        IsSuccess = false,
                        Message = $"{DeviceName}: 传入空的读取格式",
                        ErrorCode = ErrorCode.CONFIG_ERROR
                    };
                }

                // 未连接（或连接已断开）时自动连接，断线自愈
                if (tcpClient == null || !CheckPingTimeout(out _))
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

                // 地址支持纯数字(线圈/寄存器)与"地址.位号"(字内位，如 %MW7000.0 -> "7000.0")
                var pa = ParseAddress(fb.Address);
                if (!pa.Success)
                {
                    return new ResultFormat()
                    {
                        IsSuccess = false,
                        Message = pa.Error,
                        ErrorCode = ErrorCode.CONFIG_ERROR
                    };
                }
                ushort address = pa.Address;
                int bit = pa.Bit;

                ushort length = fb.Length == 0 ? (ushort)1 : fb.Length;

                var limitCheck = ValidateLength(fb.TypeCode, length, false, bit);
                if (limitCheck != null)
                {
                    return new ResultFormat(limitCheck);
                }

                for (int retry = 0; retry < 3; retry++)
                {
                    try
                    {
                        switch (fb.TypeCode)
                        {
                            case AddressType.Boolean:
                                // 纯数字地址读线圈(FC01)；带位号(如"7000.0")读保持寄存器后取字内位(%MW7000.0)
                                var bools = ReadBoolCore(address, length, bit);
                                return BuildReadResult(fb, length == 1 ? (object)bools[0] : (object)false, length > 1 ? bools : null, "读取成功", true);
                            case AddressType.Byte:
                                return new ResultFormat()
                                {
                                    TypeCode = fb.TypeCode,
                                    Message = "不支持的类型 Byte",
                                    IsSuccess = false,
                                    ErrorCode = ErrorCode.CONFIG_ERROR
                                };
                            case AddressType.Int16:
                                var int16s = ReadInt16Core(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)int16s[0] : (object)(short)0, length > 1 ? int16s : null, "读取成功", true);
                            case AddressType.UInt16:
                                var uint16s = ReadUInt16Core(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)uint16s[0] : (object)(ushort)0, length > 1 ? uint16s : null, "读取成功", true);
                            case AddressType.Int32:
                                var int32s = ReadInt32Core(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)int32s[0] : (object)0, length > 1 ? int32s : null, "读取成功", true);
                            case AddressType.UInt32:
                                var uint32s = ReadUInt32Core(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)uint32s[0] : (object)0u, length > 1 ? uint32s : null, "读取成功", true);
                            case AddressType.Int64:
                                var int64s = ReadInt64Core(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)int64s[0] : (object)0L, length > 1 ? int64s : null, "读取成功", true);
                            case AddressType.UInt64:
                                var uint64s = ReadUInt64Core(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)uint64s[0] : (object)0UL, length > 1 ? uint64s : null, "读取成功", true);
                            case AddressType.Single:
                                var singles = ReadSingleCore(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)singles[0] : (object)0f, length > 1 ? singles : null, "读取成功", true);
                            case AddressType.Double:
                                var doubles = ReadDoubleCore(address, length);
                                return BuildReadResult(fb, length == 1 ? (object)doubles[0] : (object)0d, length > 1 ? doubles : null, "读取成功", true);
                            case AddressType.String:
                                var str = ReadStringCore(address, length);
                                return BuildReadResult(fb, str, null, "读取成功", true);
                            default:
                                return new ResultFormat()
                                {
                                    Message = "不支持的类型",
                                    IsSuccess = false,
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
            lock (_lock)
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
                if (tcpClient == null || !CheckPingTimeout(out _))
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

                // 地址支持纯数字(线圈/寄存器)与"地址.位号"(字内位，如 %MW7000.0 -> "7000.0")
                var pa = ParseAddress(wf.Address);
                if (!pa.Success)
                {
                    return Fail(pa.Error);
                }
                ushort address = pa.Address;
                int bit = pa.Bit;

                ushort wlength = wf.Length == 0 ? (ushort)1 : wf.Length;

                var limitCheck = ValidateLength(wf.TypeCode, wlength, true, bit);
                if (limitCheck != null)
                {
                    return limitCheck;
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
                                        () => { WriteBoolCore(address, boolValues, bit); return Result.Success("写入成功"); },
                                        () => ReadBoolCore(address, (ushort)boolValues.Length, bit));
                                }
                                else
                                {
                                    if (!TryConvertBool(wf.Value, out bool boolValue))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, boolValue, null,
                                        () => { WriteBoolCore(address, new[] { boolValue }, bit); return Result.Success("写入成功"); },
                                        () => ReadBoolCore(address, 1, bit));
                                }
                                break;

                            case AddressType.Byte:
                                or = new Result()
                                {
                                    IsSuccess = false,
                                    Message = "不支持的类型 Byte",
                                    ErrorCode = ErrorCode.CONFIG_ERROR
                                };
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
                                    var regs16 = new ushort[int16Values.Length];
                                    for (int i = 0; i < int16Values.Length; i++)
                                    {
                                        regs16[i] = unchecked((ushort)int16Values[i]);
                                    }
                                    or = WriteWithCheck(wf.Address, default(short), int16Values,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, regs16); return Result.Success("写入成功"); },
                                        () => ReadInt16Core(address, (ushort)int16Values.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out short int16Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, int16Value, null,
                                        () => { _modbusMaster.WriteSingleRegister(_slaveId, address, unchecked((ushort)int16Value)); return Result.Success("写入成功"); },
                                        () => ReadInt16Core(address, 1));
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
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, uint16Values); return Result.Success("写入成功"); },
                                        () => ReadUInt16Core(address, (ushort)uint16Values.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out ushort uint16Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, uint16Value, null,
                                        () => { _modbusMaster.WriteSingleRegister(_slaveId, address, uint16Value); return Result.Success("写入成功"); },
                                        () => ReadUInt16Core(address, 1));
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
                                    var regs32 = new ushort[int32Values.Length * 2];
                                    for (int i = 0; i < int32Values.Length; i++)
                                    {
                                        uint u = unchecked((uint)int32Values[i]);
                                        regs32[i * 2] = (ushort)(u >> 16);
                                        regs32[i * 2 + 1] = (ushort)(u & 0xFFFF);
                                    }
                                    or = WriteWithCheck(wf.Address, default(int), int32Values,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, regs32); return Result.Success("写入成功"); },
                                        () => ReadInt32Core(address, (ushort)int32Values.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out int int32Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    uint u32 = unchecked((uint)int32Value);
                                    or = WriteWithCheck(wf.Address, int32Value, null,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, new ushort[] { (ushort)(u32 >> 16), (ushort)(u32 & 0xFFFF) }); return Result.Success("写入成功"); },
                                        () => ReadInt32Core(address, 1));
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
                                    var regsU32 = new ushort[uint32Values.Length * 2];
                                    for (int i = 0; i < uint32Values.Length; i++)
                                    {
                                        regsU32[i * 2] = (ushort)(uint32Values[i] >> 16);
                                        regsU32[i * 2 + 1] = (ushort)(uint32Values[i] & 0xFFFF);
                                    }
                                    or = WriteWithCheck(wf.Address, default(uint), uint32Values,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, regsU32); return Result.Success("写入成功"); },
                                        () => ReadUInt32Core(address, (ushort)uint32Values.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out uint uint32Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, uint32Value, null,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, new ushort[] { (ushort)(uint32Value >> 16), (ushort)(uint32Value & 0xFFFF) }); return Result.Success("写入成功"); },
                                        () => ReadUInt32Core(address, 1));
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
                                    var regs64 = new ushort[int64Values.Length * 4];
                                    for (int i = 0; i < int64Values.Length; i++)
                                    {
                                        ulong u = unchecked((ulong)int64Values[i]);
                                        regs64[i * 4] = (ushort)(u >> 48);
                                        regs64[i * 4 + 1] = (ushort)((u >> 32) & 0xFFFF);
                                        regs64[i * 4 + 2] = (ushort)((u >> 16) & 0xFFFF);
                                        regs64[i * 4 + 3] = (ushort)(u & 0xFFFF);
                                    }
                                    or = WriteWithCheck(wf.Address, default(long), int64Values,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, regs64); return Result.Success("写入成功"); },
                                        () => ReadInt64Core(address, (ushort)int64Values.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out long int64Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    ulong u64 = unchecked((ulong)int64Value);
                                    or = WriteWithCheck(wf.Address, int64Value, null,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, new ushort[] { (ushort)(u64 >> 48), (ushort)((u64 >> 32) & 0xFFFF), (ushort)((u64 >> 16) & 0xFFFF), (ushort)(u64 & 0xFFFF) }); return Result.Success("写入成功"); },
                                        () => ReadInt64Core(address, 1));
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
                                    var regsU64 = new ushort[uint64Values.Length * 4];
                                    for (int i = 0; i < uint64Values.Length; i++)
                                    {
                                        regsU64[i * 4] = (ushort)(uint64Values[i] >> 48);
                                        regsU64[i * 4 + 1] = (ushort)((uint64Values[i] >> 32) & 0xFFFF);
                                        regsU64[i * 4 + 2] = (ushort)((uint64Values[i] >> 16) & 0xFFFF);
                                        regsU64[i * 4 + 3] = (ushort)(uint64Values[i] & 0xFFFF);
                                    }
                                    or = WriteWithCheck(wf.Address, default(ulong), uint64Values,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, regsU64); return Result.Success("写入成功"); },
                                        () => ReadUInt64Core(address, (ushort)uint64Values.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out ulong uint64Value))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    or = WriteWithCheck(wf.Address, uint64Value, null,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, new ushort[] { (ushort)(uint64Value >> 48), (ushort)((uint64Value >> 32) & 0xFFFF), (ushort)((uint64Value >> 16) & 0xFFFF), (ushort)(uint64Value & 0xFFFF) }); return Result.Success("写入成功"); },
                                        () => ReadUInt64Core(address, 1));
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
                                    var regsF = new ushort[floatValues.Length * 2];
                                    for (int i = 0; i < floatValues.Length; i++)
                                    {
                                        byte[] fb = BitConverter.GetBytes(floatValues[i]);
                                        regsF[i * 2] = (ushort)((fb[3] << 8) | fb[2]);
                                        regsF[i * 2 + 1] = (ushort)((fb[1] << 8) | fb[0]);
                                    }
                                    or = WriteWithCheck(wf.Address, default(float), floatValues,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, regsF); return Result.Success("写入成功"); },
                                        () => ReadSingleCore(address, (ushort)floatValues.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out float floatValue))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    byte[] fb = BitConverter.GetBytes(floatValue);
                                    or = WriteWithCheck(wf.Address, floatValue, null,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, new ushort[] { (ushort)((fb[3] << 8) | fb[2]), (ushort)((fb[1] << 8) | fb[0]) }); return Result.Success("写入成功"); },
                                        () => ReadSingleCore(address, 1));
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
                                    var regsD = new ushort[doubleValues.Length * 4];
                                    for (int i = 0; i < doubleValues.Length; i++)
                                    {
                                        byte[] db = BitConverter.GetBytes(doubleValues[i]);
                                        regsD[i * 4] = (ushort)((db[7] << 8) | db[6]);
                                        regsD[i * 4 + 1] = (ushort)((db[5] << 8) | db[4]);
                                        regsD[i * 4 + 2] = (ushort)((db[3] << 8) | db[2]);
                                        regsD[i * 4 + 3] = (ushort)((db[1] << 8) | db[0]);
                                    }
                                    or = WriteWithCheck(wf.Address, default(double), doubleValues,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, regsD); return Result.Success("写入成功"); },
                                        () => ReadDoubleCore(address, (ushort)doubleValues.Length));
                                }
                                else
                                {
                                    if (!TryConvertValue(wf.Value, out double doubleValue))
                                    {
                                        or = Fail($"[{wf.Value}]转换错误");
                                        break;
                                    }
                                    byte[] db = BitConverter.GetBytes(doubleValue);
                                    or = WriteWithCheck(wf.Address, doubleValue, null,
                                        () => { _modbusMaster.WriteMultipleRegisters(_slaveId, address, new ushort[] { (ushort)((db[7] << 8) | db[6]), (ushort)((db[5] << 8) | db[4]), (ushort)((db[3] << 8) | db[2]), (ushort)((db[1] << 8) | db[0]) }); return Result.Success("写入成功"); },
                                        () => ReadDoubleCore(address, 1));
                                }
                                break;

                            case AddressType.String:
                                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                                {
                                    var strValues = wf.Values.Cast<object>().Select(x => x?.ToString()).ToArray();
                                    var joined = string.Join(",", strValues);
                                    byte[] sbytes = Encoding.ASCII.GetBytes(joined);
                                    or = WriteStringWithCheck(wf.Address, address, joined, sbytes);
                                }
                                else
                                {
                                    if (wf.Value == null)
                                    {
                                        or = Fail("写入数据为空");
                                        break;
                                    }
                                    var strValue = wf.Value.ToString();
                                    byte[] sbytes = Encoding.ASCII.GetBytes(strValue);
                                    or = WriteStringWithCheck(wf.Address, address, strValue, sbytes);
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

        #region 读取核心

        /// <summary>
        /// 读取布尔值：bit 小于0 读线圈(FC01)；bit 大于等于0 则读保持寄存器(FC03)后取字内位，
        /// 对应施耐德 %MW&lt;addr&gt;.&lt;bit&gt; 的位访问（如地址 "7000.0"）
        /// </summary>
        private bool[] ReadBoolCore(ushort address, ushort length, int bit = -1)
        {
            if (bit < 0)
            {
                return _modbusMaster.ReadCoils(_slaveId, address, length);
            }

            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, length);
            var values = new bool[length];
            for (int i = 0; i < length; i++)
            {
                values[i] = ((registers[i] >> bit) & 1) == 1;
            }
            return values;
        }

        /// <summary>
        /// 写入布尔值：bit 小于0 写线圈；bit 大于等于0 按"读寄存器-改位-写回"处理字内位，
        /// 避免破坏同一寄存器里的其他位
        /// </summary>
        private void WriteBoolCore(ushort address, bool[] values, int bit)
        {
            if (bit < 0)
            {
                if (values.Length == 1)
                {
                    _modbusMaster.WriteSingleCoil(_slaveId, address, values[0]);
                }
                else
                {
                    _modbusMaster.WriteMultipleCoils(_slaveId, address, values);
                }
                return;
            }

            // 位号模式：先读出原寄存器值，只改目标位，再写回
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)values.Length);
            for (int i = 0; i < values.Length; i++)
            {
                if (values[i])
                {
                    registers[i] |= (ushort)(1 << bit);
                }
                else
                {
                    registers[i] &= unchecked((ushort)~(1 << bit));
                }
            }
            if (values.Length == 1)
            {
                _modbusMaster.WriteSingleRegister(_slaveId, address, registers[0]);
            }
            else
            {
                _modbusMaster.WriteMultipleRegisters(_slaveId, address, registers);
            }
        }

        private short[] ReadInt16Core(ushort address, ushort length)
        {
            return _modbusMaster.ReadHoldingRegisters(_slaveId, address, length)
                .Select(r => unchecked((short)r)).ToArray();
        }

        private ushort[] ReadUInt16Core(ushort address, ushort length)
        {
            return _modbusMaster.ReadHoldingRegisters(_slaveId, address, length);
        }

        private int[] ReadInt32Core(ushort address, ushort length)
        {
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 2));
            var values = new int[length];
            for (int i = 0; i < length; i++)
            {
                values[i] = (registers[i * 2] << 16) | registers[i * 2 + 1];
            }
            return values;
        }

        private uint[] ReadUInt32Core(ushort address, ushort length)
        {
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 2));
            var values = new uint[length];
            for (int i = 0; i < length; i++)
            {
                values[i] = unchecked((uint)((registers[i * 2] << 16) | registers[i * 2 + 1]));
            }
            return values;
        }

        private long[] ReadInt64Core(ushort address, ushort length)
        {
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 4));
            var values = new long[length];
            for (int i = 0; i < length; i++)
            {
                values[i] = ((long)registers[i * 4] << 48) |
                           ((long)registers[i * 4 + 1] << 32) |
                           ((long)registers[i * 4 + 2] << 16) |
                           registers[i * 4 + 3];
            }
            return values;
        }

        private ulong[] ReadUInt64Core(ushort address, ushort length)
        {
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 4));
            var values = new ulong[length];
            for (int i = 0; i < length; i++)
            {
                values[i] = ((ulong)registers[i * 4] << 48) |
                           ((ulong)registers[i * 4 + 1] << 32) |
                           ((ulong)registers[i * 4 + 2] << 16) |
                           registers[i * 4 + 3];
            }
            return values;
        }

        private float[] ReadSingleCore(ushort address, ushort length)
        {
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 2));
            var values = new float[length];
            for (int i = 0; i < length; i++)
            {
                int bits = (registers[i * 2] << 16) | registers[i * 2 + 1];
                values[i] = BitConverter.ToSingle(BitConverter.GetBytes(bits), 0);
            }
            return values;
        }

        private double[] ReadDoubleCore(ushort address, ushort length)
        {
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 4));
            var values = new double[length];
            for (int i = 0; i < length; i++)
            {
                long bits = ((long)registers[i * 4] << 48) |
                           ((long)registers[i * 4 + 1] << 32) |
                           ((long)registers[i * 4 + 2] << 16) |
                           registers[i * 4 + 3];
                values[i] = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            }
            return values;
        }

        /// <summary>
        /// 读取字符串：按 Modbus 标准约定每个寄存器两个字符、高字节在前
        /// </summary>
        private string ReadStringCore(ushort address, ushort length)
        {
            var registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, length);
            var chars = new char[registers.Length * 2];
            for (int i = 0; i < registers.Length; i++)
            {
                chars[i * 2] = (char)((registers[i] >> 8) & 0xFF);
                chars[i * 2 + 1] = (char)(registers[i] & 0xFF);
            }
            return new string(chars).TrimEnd('\0');
        }

        #endregion

        #region 字符串写入与校验

        private Result WriteStringWithCheck(string displayAddress, ushort address, string value, byte[] bytes)
        {
            // 确保字节数为偶数（原逻辑：奇数补空格）
            int byteCount = bytes.Length;
            if (byteCount % 2 != 0)
            {
                byteCount++;
            }
            int regCount = byteCount / 2;
            if (regCount == 0)
            {
                return Fail("字符串为空");
            }

            return WriteWithCheck(displayAddress, value, null,
                () => { WriteStringCore(address, bytes); return Result.Success("写入成功"); },
                () => new string[] { ReadStringCore(address, (ushort)regCount) });
        }

        /// <summary>
        /// 写入字符串：按 Modbus 标准约定每个寄存器两个字符、高字节在前
        /// </summary>
        private void WriteStringCore(ushort address, byte[] bytes)
        {
            int byteCount = bytes.Length % 2 == 0 ? bytes.Length : bytes.Length + 1;
            int regCount = byteCount / 2;
            var registers = new ushort[regCount];
            for (int i = 0; i < regCount; i++)
            {
                byte hi = bytes.Length > i * 2 ? bytes[i * 2] : (byte)' ';
                byte lo = bytes.Length > i * 2 + 1 ? bytes[i * 2 + 1] : (byte)' ';
                registers[i] = (ushort)((hi << 8) | lo);
            }
            _modbusMaster.WriteMultipleRegisters(_slaveId, address, registers);
        }

        #endregion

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
        /// 解析Modbus地址：
        /// <para>纯数字：寄存器/线圈起始地址</para>
        /// <para>地址.位号（如 7000.0）：保持寄存器起始地址 + 字内位号(0-15)，对应施耐德 %MW7000.0</para>
        /// </summary>
        private static ParsedAddress ParseAddress(string input)
        {
            var result = new ParsedAddress { Bit = -1 };
            if (string.IsNullOrWhiteSpace(input))
            {
                result.Error = "地址为空";
                return result;
            }

            string[] parts = input.Trim().Split('.');
            if (parts.Length > 2)
            {
                result.Error = $"地址`{input}`格式错误，应为[地址]或[地址.位号]";
                return result;
            }

            if (!ushort.TryParse(parts[0], out result.Address))
            {
                result.Error = $"地址`{input}`不是合法的Modbus寄存器地址(0-65535)";
                return result;
            }

            if (parts.Length == 2)
            {
                if (!int.TryParse(parts[1], out int bit) || bit < 0 || bit > 15)
                {
                    result.Error = $"`{input}`位号必须是0-15";
                    return result;
                }
                result.Bit = bit;
            }

            result.Success = true;
            return result;
        }

        private struct ParsedAddress
        {
            public ushort Address;
            /// <summary>字内位号，-1 表示整地址（线圈/寄存器）</summary>
            public int Bit;
            public bool Success;
            public string Error;
        }

        /// <summary>
        /// 校验单次读写占用的寄存器/线圈数量，避免超出 Modbus 协议单帧上限。
        /// bit 大于等于0 时表示按位号访问寄存器，数量上限按寄存器算
        /// </summary>
        private static Result ValidateLength(AddressType type, ushort length, bool isWrite, int bit = -1)
        {
            int count;
            switch (type)
            {
                case AddressType.Boolean:
                    count = length;
                    break;
                case AddressType.Int16:
                case AddressType.UInt16:
                case AddressType.String:
                    count = length;
                    break;
                case AddressType.Int32:
                case AddressType.UInt32:
                case AddressType.Single:
                    count = length * 2;
                    break;
                case AddressType.Int64:
                case AddressType.UInt64:
                case AddressType.Double:
                    count = length * 4;
                    break;
                default:
                    return null;
            }

            int limit = isWrite ? 123 : 125;
            // 只有按线圈访问时才适用线圈上限；位号模式实际是读寄存器
            if (type == AddressType.Boolean && bit < 0)
            {
                limit = isWrite ? 1968 : 2000;
            }
            if (count > limit)
            {
                return new Result()
                {
                    IsSuccess = false,
                    ErrorCode = ErrorCode.CONFIG_ERROR,
                    Message = $"单次{(isWrite ? "写入" : "读取")}的{(type == AddressType.Boolean ? "线圈" : "寄存器")}数[{count}]超过Modbus限制[{limit}]，请减小Length"
                };
            }
            return null;
        }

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
        /// 写入后回读校验，不一致时重复写入（Config.CheckWrite 开启时生效，适用于所有写入类型）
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
