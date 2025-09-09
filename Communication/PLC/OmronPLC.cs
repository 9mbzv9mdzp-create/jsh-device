using Communication.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using HslCommunication.Profinet.Omron;
using HslCommunication.Core;
using HslCommunication;

namespace Communication.PLC
{
    public sealed class OmronPLC : PLCBase
    {
        OmronFinsNet omronPlc;
        public OmronPLC() { }
        private new OmronConfig Config => base.Config as OmronConfig;
        public OmronPLC(OmronConfig config) :base(config)
        {

        }
        public override Result Connect()
        {
            omronPlc?.ConnectClose();
            omronPlc?.Dispose();
            omronPlc = new OmronFinsNet(Config.IP, Config.Port)
            {
                ConnectTimeOut = Config.ConnectTimeOut,
                ReceiveTimeOut = Config.ReceiveTimeOut, 
            };
            omronPlc.ByteTransform.DataFormat = Config.DataFormat;
            var result = omronPlc.ConnectServer();
            return GetReuslt($"{Config.IP}:{Config.Port}，{(result.IsSuccess ? "连接成功!" : result.Message)}", result.IsSuccess);

        }

        public override Result Disconnect()
        {
            omronPlc?.ConnectClose();
            omronPlc?.Dispose();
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
                    var readBool = omronPlc.ReadBool(fb.Address);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = readBool.Content,
                        Results = null,
                        Message = readBool.Message,
                        IsSuccess = readBool.IsSuccess

                    };
                case AddressType.Byte:
                    var readByte = omronPlc.Read(fb.Address, length);
                    if (readByte.Content == null)
                    {
                        readByte.Content = new byte[] { 0 };
                    }
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readByte.Content[0] : 0,
                        Results = length > 1 ? readByte.Content : null,
                        Message = readByte.Message,
                        IsSuccess = readByte.IsSuccess
                    };
                case AddressType.Int16:
                    var readInt16 = omronPlc.ReadInt16(fb.Address, length);
                    if (readInt16.Content == null)
                    {
                        readInt16.Content = new short[] { 0 };
                    }
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readInt16.Content[0] : 0,
                        Results = length > 1 ? readInt16.Content : null,
                        Message = readInt16.Message,
                        IsSuccess = readInt16.IsSuccess
                    };
                case AddressType.UInt16:
                    var readUint16 = omronPlc.ReadUInt16(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readUint16.Content[0] : 0,
                        Results = length > 1 ? readUint16.Content : null,
                        Message = readUint16.Message,
                        IsSuccess = readUint16.IsSuccess
                    };
                case AddressType.Int32:
                    var readInt32 = omronPlc.ReadInt32(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readInt32.Content[0] : 0,
                        Results = length > 1 ? readInt32.Content : null,
                        Message = readInt32.Message,
                        IsSuccess = readInt32.IsSuccess
                    };
                case AddressType.UInt32:
                    var readUInt32 = omronPlc.ReadUInt32(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readUInt32.Content[0] : 0,
                        Results = length > 1 ? readUInt32.Content : null,
                        Message = readUInt32.Message,
                        IsSuccess = readUInt32.IsSuccess
                    };
                case AddressType.Int64:
                    var readInt64 = omronPlc.ReadInt64(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readInt64.Content[0] : 0,
                        Results = length > 1 ? readInt64.Content : null,
                        Message = readInt64.Message,
                        IsSuccess = readInt64.IsSuccess
                    };
                case AddressType.UInt64:
                    var readUInt64 = omronPlc.ReadUInt64(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readUInt64.Content[0] : 0,
                        Results = length > 1 ? readUInt64.Content : null,
                        IsSuccess = readUInt64.IsSuccess,
                        Message = readUInt64.Message
                    };
                case AddressType.Double:
                    var readDouble = omronPlc.ReadDouble(fb.Address, length);
                    return new ResultFormat()
                    {
                        TypeCode = fb.TypeCode,
                        Result = length == 1 ? readDouble.Content[0] : 0,
                        Results = length > 1 ? readDouble.Content : null,
                        Message = readDouble.Message,
                        IsSuccess = readDouble.IsSuccess
                    };
                case AddressType.String:
                    var readString = omronPlc.ReadString(fb.Address, length);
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
            if (!CheckPingTimeout(out var result))
            {
                return result;
            }

            OperateResult or;
            switch (wf.TypeCode)
            {
                case AddressType.Boolean:
                    var btp = bool.TryParse(wf.Value.ToString(), out bool boolvalue);
                    if (!btp)
                    {
                        or = new OperateResult()
                        {
                            IsSuccess = false,
                            Message = $"[{wf.Value}]转换错误"
                        };
                        break;
                    }
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<bool>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, boolvalue);
                    }

                    break;
                case AddressType.Byte:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<byte>().ToArray());
                    }
                    else
                    {
                        or = omronPlc   .Write(wf.Address, (byte)wf.Value);
                    }
                    break;
                case AddressType.Int16:
                    var stp = short.TryParse(wf.Value.ToString(), out short shortvalue);
                    if (!stp)
                    {
                        or = new OperateResult()
                        {
                            IsSuccess = false,
                            Message = $"[{wf.Value}]转换错误"
                        };
                        break;
                    }
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<short>().ToArray());
                        if (Config.CheckWrite)
                        {
                            bool checkOk = false;
                            int count = Config.RewriteCount;
                            if (count <= 0) count = 1;
                            OperateResult tempOr = or;
                            for (int i = 0; i < count; i++)
                            {
                                var check = omronPlc.ReadInt16(wf.Address, wf.Length);
                                if (check.IsSuccess)
                                {
                                    var values = wf.Values.OfType<short>().ToArray();
                                    for (int j = 0; j < wf.Values.Count; j++)
                                    {
                                        if (check.Content[j] != values[j])
                                        {
                                            //不相等 直接跳出检查，进入重复写
                                            checkOk = false;
                                            break;
                                        }
                                        else
                                        {
                                            checkOk = true;
                                        }
                                    }
                                    //相等直接跳出
                                    if (checkOk)
                                    {
                                        or = tempOr;
                                        break;
                                    }
                                }
                                //不相等重复写
                                tempOr = omronPlc.Write(wf.Address, wf.Values.OfType<short>().ToArray());
                                if (!checkOk)
                                    or = new OperateResult() { IsSuccess = false, Message = $"写入值与读取值不一致,写[{string.Join(",", wf.Value)}],读[{string.Join(",", check.Content)}]" };
                            }
                        }
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, shortvalue);
                        if (Config.CheckWrite)
                        {
                            bool checkOk = false;
                            int count = Config.RewriteCount;
                            if (count <= 0) count = 1;
                            OperateResult tempOr = or;
                            for (int i = 0; i < count; i++)
                            {
                                var check = omronPlc.ReadInt16(wf.Address);
                                if (check.IsSuccess && check.Content == shortvalue)
                                {
                                    //如果读取的值相等 则直接跳出进入重复写
                                    or = tempOr;
                                    break;
                                }
                                //不相等重复写
                                tempOr = omronPlc.Write(wf.Address, shortvalue);
                                if (!checkOk) or = new OperateResult() { IsSuccess = false, Message = $"写入值与读取值不一致,写[{shortvalue}],读[{check.Content}]" };
                            }
                        }
                    }
                    break;
                case AddressType.UInt16:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<ushort>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (ushort)wf.Value);
                    }
                    break;
                case AddressType.Int32:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<int>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (int)wf.Value);
                    }
                    break;
                case AddressType.UInt32:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<uint>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (uint)wf.Value);
                    }
                    break;
                case AddressType.Int64:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<long>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (long)wf.Value);
                    }
                    break;
                case AddressType.UInt64:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<ulong>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (ulong)wf.Value);
                    }
                    break;
                case AddressType.Single:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<float>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (float)wf.Value);
                    }
                    break;
                case AddressType.Double:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, wf.Values.OfType<double>().ToArray());
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (double)wf.Value);
                    }
                    break;
                case AddressType.String:
                    if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    {
                        or = omronPlc.Write(wf.Address, string.Join(",", wf.Values.OfType<string>()));
                    }
                    else
                    {
                        or = omronPlc.Write(wf.Address, (string)wf.Value);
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
