using Communication.Configs; 
using Communication.DataAnnotations;
using HslCommunication;
using HslCommunication.ModBus;
using System;
using System.Linq;

namespace Communication.PLC
{
    [DependOn(typeof(ModelbusConfig))] 
    public sealed class SchneiderPLC : PLCBase
    {
        ModbusTcpNet modbus;

        private new ModelbusConfig Config => base.Config as ModelbusConfig;
        public SchneiderPLC() { }
        public SchneiderPLC(ModelbusConfig config) : base(config)
        {

        }
        public override Result Connect()
        {
            modbus?.ConnectClose();
            modbus?.Dispose();
            modbus = new ModbusTcpNet(Config.IP,Config.Port,Config.Station)
            {
                Port = Config.Port,
                ConnectTimeOut = Config.ConnectTimeOut,
                ReceiveTimeOut = Config.ReceiveTimeOut
            };
            var result = modbus.ConnectServer();
            return GetReuslt($"{Config.IP}:{Config.Port}，{result.Message}", result.IsSuccess); 
        }

        public override Result Disconnect()
        { 
            modbus?.ConnectClose();
            modbus?.Dispose();
            return GetReuslt($"{Config.IP}:{Config.Port}断开连接");
        }

        public override ResultFormat Read(ReadFormat fb)
        {
            if (fb == null)
            {
                return new ResultFormat()
                {
                    IsSuccess = false,
                    Message = $"{DeviceName}:传入空的读取格式"
                };
            }
            if (!CheckPingTimeout(out var result))
            {
                return new ResultFormat(result);
            }
            ushort length = fb.Length == 0 ? (ushort)1 : fb.Length;

            switch (fb.TypeCode)
            {
                case AddressType.Boolean:
                    var readBool = modbus.ReadBool(fb.Address, length);
                    return new ResultFormat()
                    {           
                        TypeCode = fb.TypeCode,
                        Result = length == 1 && readBool.Content[0],
                        Results = length > 1 ? readBool.Content : null,
                        Message = readBool.Message,
                        IsSuccess = readBool.IsSuccess
                    };
                case AddressType.Byte: 
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Message = "不支持的类型 Byte",
                        IsSuccess = false
                    };
                case AddressType.Int16:
                    var readInt16 = modbus.ReadInt16(fb.Address, length);
                    return new ResultFormat()
                    { 
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readInt16.Content[0] : 0,
                        Results = length > 1 ? readInt16.Content : null,
                        Message = readInt16.Message,
                        IsSuccess = readInt16.IsSuccess
                    };
                case AddressType.UInt16:
                    var readUint16 = modbus.ReadInt32(fb.Address, length);
                    return new ResultFormat()
                    { 
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readUint16.Content[0] : 0,
                        Results = length > 1 ? readUint16.Content : null,
                        Message = readUint16.Message
                    };
                case AddressType.Int32:
                    var readInt32 = modbus.ReadInt32(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readInt32.Content[0] : 0,
                        Results = length > 1 ? readInt32.Content : null,
                        Message = readInt32.Message,
                        IsSuccess = readInt32.IsSuccess
                    };
                case AddressType.UInt32:
                    var readUInt32 = modbus.ReadUInt32(fb.Address, length);
                    return new ResultFormat()
                    { 
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readUInt32.Content[0] : 0,
                        Results = length > 1 ? readUInt32.Content : null,
                        Message = readUInt32.Message,
                        IsSuccess = readUInt32.IsSuccess
                    };
                case AddressType.Int64:
                    var readInt64 = modbus.ReadInt64(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readInt64.Content[0] : 0,
                        Results = length > 1 ? readInt64.Content : null,
                        Message = readInt64.Message,
                        IsSuccess = readInt64.IsSuccess
                    };
                case AddressType.UInt64:
                    var readUInt64 = modbus.ReadUInt64(fb.Address, length);
                    return new ResultFormat()
                    { 
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readUInt64.Content[0] : 0,
                        Results = length > 1 ? readUInt64.Content : null,
                        Message = readUInt64.Message
                    };
                case AddressType.Double:
                    var readDouble = modbus.ReadDouble(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readDouble.Content[0] : 0,
                        Results = length > 1 ? readDouble.Content : null,
                        Message = readDouble.Message,
                        IsSuccess = readDouble.IsSuccess
                    };
                case AddressType.String:
                    var readString = modbus.ReadString(fb.Address, length);
                    return new ResultFormat()
                    { 
                        TypeCode = fb.TypeCode,
                        Result = readString.Content,
                        Message = readString.Message,
                        IsSuccess = readString.IsSuccess
                    };
                default:
                    return new ResultFormat()
                    {
                        Message = "不支持的类型",
                        IsSuccess = false
                    };
            }
        }

        public override Result Write(WriteFormat wf)
        {
            if (wf == null)
            {
                return new Result()
                {
                    IsSuccess = false,
                    Message = $"{DeviceName}:传入空的读取格式"
                };
            }
            if (!TryPing())
            {
                return new ResultFormat()
                {
                    IsSuccess = false,
                    ErrorCode = 1006,
                    Message = $"{DeviceName}.{Config.IP}:{Config.Port},连接超过500毫秒，检查网络连接！",
                };
            }
            OperateResult or;
            switch (wf.TypeCode)
            {
                case AddressType.Boolean:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<bool>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (bool)wf.Value);
                    }

                    break;
                case AddressType.Byte:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<byte>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (byte)wf.Value);
                    }
                    break;
                case AddressType.Int16:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<short>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (short)wf.Value);
                    }
                    break;
                case AddressType.UInt16:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<ushort>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (ushort)wf.Value);
                    }
                    break;
                case AddressType.Int32:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<int>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (int)wf.Value);
                    }
                    break;
                case AddressType.UInt32:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<uint>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (uint)wf.Value);
                    }
                    break;
                case AddressType.Int64:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<long>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (long)wf.Value);
                    }
                    break;
                case AddressType.UInt64:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<ulong>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (ulong)wf.Value);
                    }
                    break;
                case AddressType.Single:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<float>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (float)wf.Value);
                    }
                    break;
                case AddressType.Double:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, wf.Values.OfType<double>().ToArray());
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (double)wf.Value);
                    }
                    break;
                case AddressType.String:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = modbus.Write(wf.Address, string.Join(",", wf.Values.OfType<string>()));
                    }
                    else
                    {
                        or = modbus.Write(wf.Address, (string)wf.Value);
                    }
                    break;
                default:
                    or = new OperateResult() { IsSuccess = false, Message = "错误的类型!" };
                    break;
            }
            return GetReuslt(or.Message, or.IsSuccess);
        }
    }
}
