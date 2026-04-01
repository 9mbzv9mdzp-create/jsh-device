using Communication.Configs;
using Communication.DataAnnotations;
using NModbus;
using System;
using System.Linq;
using System.Net.Sockets;
using System.Threading.Tasks;
using Utility.Extensions;

namespace Communication.PLC
{
    [DependOn(typeof(ModelbusConfig))]
    public sealed class SchneiderPLC : PLCBase
    {
        private TcpClient tcpClient;
        private byte _slaveId;
        private IModbusMaster _modbusMaster;
        private readonly ModbusFactory factory = new ModbusFactory();
        private readonly object _lock = new object();
        private new ModelbusConfig Config => base.Config as ModelbusConfig;
        public SchneiderPLC() { }
        public SchneiderPLC(ModelbusConfig config) : base(config)
        {

        }
        public override Result Connect()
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
                    return GetReuslt($"{Config.IP}:{Config.Port}，连接超时，请检查网络,[{Config.ConnectTimeOut}]", false);
                }
                _modbusMaster = factory.CreateMaster(tcpClient);
                return GetReuslt($"{Config.IP}:{Config.Port}，连接成功!", true);
            }
            catch (Exception ex)
            {
                return GetReuslt($"{Config.IP}:{Config.Port}，连接失败:{ex.Message}", false);
            }
        }

        public override Result Disconnect()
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

        public override ResultFormat Read(ReadFormat fb)
        {
            if (fb == null)
            {
                return new ResultFormat()
                {
                    IsSuccess = false,
                    Message = $"{DeviceName}: 传入空的读取格式"
                };
            }
            if (!CheckPingTimeout(out var result))
            {
                return new ResultFormat(result);
            }

            ushort length = fb.Length == 0 ? (ushort)1 : fb.Length;

            try
            {
                switch (fb.TypeCode)
                {
                    case AddressType.Boolean:
                        return ReadBoolean(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.Byte:
                        return new ResultFormat()
                        {
                            TypeCode = fb.TypeCode,
                            Message = "不支持的类型 Byte",
                            IsSuccess = false
                        };
                    case AddressType.Int16:
                        return ReadInt16(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.UInt16:
                        return ReadUInt16(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.Int32:
                        return ReadInt32(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.UInt32:
                        return ReadUInt32(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.Int64:
                        return ReadInt64(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.UInt64:
                        return ReadUInt64(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.Double:
                        return ReadDouble(fb.Address.CastTo<ushort>(0), length);
                    case AddressType.String:
                        return ReadString(fb.Address.CastTo<ushort>(0), length);
                    default:
                        return new ResultFormat()
                        {
                            Message = "不支持的类型",
                            IsSuccess = false
                        };
                }
            }
            catch (Exception ex)
            {
                return new ResultFormat()
                {
                    IsSuccess = false,
                    Message = $"{DeviceName}: 读取失败 - {ex.Message}"
                };
            }
        }

        private ResultFormat ReadBoolean(ushort address, ushort length)
        {
            //lock (_lock)
            {
                bool[] values = _modbusMaster.ReadCoils(_slaveId, address, length);
                return new ResultFormat()
                {
                    TypeCode = AddressType.Boolean,
                    Result = length == 1 ? values[0] : false,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadInt16(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, length);
                short[] values = registers.Select(r => (short)r).ToArray();
                return new ResultFormat()
                {
                    TypeCode = AddressType.Int16,
                    Result = length == 1 ? values[0] : (short)0,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadUInt16(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] values = _modbusMaster.ReadHoldingRegisters(_slaveId, address, length);
                return new ResultFormat()
                {
                    TypeCode = AddressType.UInt16,
                    Result = length == 1 ? values[0] : (ushort)0,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadInt32(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 2));
                int[] values = new int[length];
                for (int i = 0; i < length; i++)
                {
                    values[i] = (registers[i * 2] << 16) | registers[i * 2 + 1];
                }
                return new ResultFormat()
                {
                    TypeCode = AddressType.Int32,
                    Result = length == 1 ? values[0] : 0,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadUInt32(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 2));
                uint[] values = new uint[length];
                for (int i = 0; i < length; i++)
                {
                    values[i] = (uint)((registers[i * 2] << 16) | registers[i * 2 + 1]);
                }
                return new ResultFormat()
                {
                    TypeCode = AddressType.UInt32,
                    Result = length == 1 ? values[0] : 0u,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadInt64(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 4));
                long[] values = new long[length];
                for (int i = 0; i < length; i++)
                {
                    values[i] = ((long)registers[i * 4] << 48) |
                               ((long)registers[i * 4 + 1] << 32) |
                               ((long)registers[i * 4 + 2] << 16) |
                               registers[i * 4 + 3];
                }
                return new ResultFormat()
                {
                    TypeCode = AddressType.Int64,
                    Result = length == 1 ? values[0] : 0L,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadUInt64(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 4));
                ulong[] values = new ulong[length];
                for (int i = 0; i < length; i++)
                {
                    values[i] = ((ulong)registers[i * 4] << 48) |
                               ((ulong)registers[i * 4 + 1] << 32) |
                               ((ulong)registers[i * 4 + 2] << 16) |
                               registers[i * 4 + 3];
                }
                return new ResultFormat()
                {
                    TypeCode = AddressType.UInt64,
                    Result = length == 1 ? values[0] : 0uL,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadDouble(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, (ushort)(length * 4));
                double[] values = new double[length];
                for (int i = 0; i < length; i++)
                {
                    byte[] bytes = new byte[8];
                    Buffer.BlockCopy(registers, i * 4 * 2, bytes, 0, 8);
                    values[i] = BitConverter.ToDouble(bytes, 0);
                }
                return new ResultFormat()
                {
                    TypeCode = AddressType.Double,
                    Result = length == 1 ? values[0] : 0.0,
                    Results = length > 1 ? values : null,
                    Message = "读取成功",
                    IsSuccess = true
                };
            }
        }

        private ResultFormat ReadString(ushort address, ushort length)
        {
            //lock (_lock)
            {
                ushort[] registers = _modbusMaster.ReadHoldingRegisters(_slaveId, address, length);
                byte[] bytes = new byte[registers.Length * 2];
                Buffer.BlockCopy(registers, 0, bytes, 0, bytes.Length);
                string value = System.Text.Encoding.ASCII.GetString(bytes).TrimEnd('\0');
                return new ResultFormat()
                {
                    TypeCode = AddressType.String,
                    Result = value,
                    Message = "读取成功",
                    IsSuccess = true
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
                    Message = $"{DeviceName}:传入空的写入格式"
                };
            }

            if (!CheckPingTimeout(out var result))
            {
                return new ResultFormat(result);
            }

            try
            {
                switch (wf.TypeCode)
                {
                    case AddressType.Boolean:
                        return WriteBoolean(wf);
                    case AddressType.Byte:
                        return new Result()
                        {
                            IsSuccess = false,
                            Message = "不支持的类型 Byte"
                        };
                    case AddressType.Int16:
                        return WriteInt16(wf);
                    case AddressType.UInt16:
                        return WriteUInt16(wf);
                    case AddressType.Int32:
                        return WriteInt32(wf);
                    case AddressType.UInt32:
                        return WriteUInt32(wf);
                    case AddressType.Int64:
                        return WriteInt64(wf);
                    case AddressType.UInt64:
                        return WriteUInt64(wf);
                    case AddressType.Single:
                        return WriteSingle(wf);
                    case AddressType.Double:
                        return WriteDouble(wf);
                    case AddressType.String:
                        return WriteString(wf);
                    default:
                        return new Result()
                        {
                            IsSuccess = false,
                            Message = "错误的类型!"
                        };
                }
            }
            catch (Exception ex)
            {
                return new Result()
                {
                    IsSuccess = false,
                    Message = $"{DeviceName}:写入失败 - {ex.Message}"
                };
            }
        }

        private Result WriteBoolean(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    bool[] values = wf.Values.OfType<bool>().ToArray();
                    _modbusMaster.WriteMultipleCoils(_slaveId, wf.Address.CastTo<ushort>(0), values);
                }
                else
                {
                    _modbusMaster.WriteSingleCoil(_slaveId, wf.Address.CastTo<ushort>(0), (bool)wf.Value);
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteInt16(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    short[] values = wf.Values.OfType<short>().ToArray();
                    ushort[] registers = values.Select(v => (ushort)v).ToArray();
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                else
                {
                    _modbusMaster.WriteSingleRegister(_slaveId, wf.Address.CastTo<ushort>(0), (ushort)(short)wf.Value);
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteUInt16(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    ushort[] values = wf.Values.OfType<ushort>().ToArray();
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), values);
                }
                else
                {
                    _modbusMaster.WriteSingleRegister(_slaveId, wf.Address.CastTo<ushort>(0), (ushort)wf.Value);
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteInt32(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    int[] values = wf.Values.OfType<int>().ToArray();
                    ushort[] registers = new ushort[values.Length * 2];
                    for (int i = 0; i < values.Length; i++)
                    {
                        byte[] bytes = BitConverter.GetBytes(values[i]);
                        registers[i * 2] = BitConverter.ToUInt16(bytes, 2); // 高16位
                        registers[i * 2 + 1] = BitConverter.ToUInt16(bytes, 0); // 低16位
                    }
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                else
                {
                    int value = (int)wf.Value;
                    byte[] bytes = BitConverter.GetBytes(value);
                    ushort high = BitConverter.ToUInt16(bytes, 2);
                    ushort low = BitConverter.ToUInt16(bytes, 0);
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), new ushort[] { high, low });
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteUInt32(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    uint[] values = wf.Values.OfType<uint>().ToArray();
                    ushort[] registers = new ushort[values.Length * 2];
                    for (int i = 0; i < values.Length; i++)
                    {
                        byte[] bytes = BitConverter.GetBytes(values[i]);
                        registers[i * 2] = BitConverter.ToUInt16(bytes, 2); // 高16位
                        registers[i * 2 + 1] = BitConverter.ToUInt16(bytes, 0); // 低16位
                    }
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                else
                {
                    uint value = (uint)wf.Value;
                    byte[] bytes = BitConverter.GetBytes(value);
                    ushort high = BitConverter.ToUInt16(bytes, 2);
                    ushort low = BitConverter.ToUInt16(bytes, 0);
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), new ushort[] { high, low });
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteInt64(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    long[] values = wf.Values.OfType<long>().ToArray();
                    ushort[] registers = new ushort[values.Length * 4];
                    for (int i = 0; i < values.Length; i++)
                    {
                        byte[] bytes = BitConverter.GetBytes(values[i]);
                        registers[i * 4] = BitConverter.ToUInt16(bytes, 6);
                        registers[i * 4 + 1] = BitConverter.ToUInt16(bytes, 4);
                        registers[i * 4 + 2] = BitConverter.ToUInt16(bytes, 2);
                        registers[i * 4 + 3] = BitConverter.ToUInt16(bytes, 0);
                    }
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                else
                {
                    long value = (long)wf.Value;
                    byte[] bytes = BitConverter.GetBytes(value);
                    ushort[] registers = new ushort[4];
                    registers[0] = BitConverter.ToUInt16(bytes, 6);
                    registers[1] = BitConverter.ToUInt16(bytes, 4);
                    registers[2] = BitConverter.ToUInt16(bytes, 2);
                    registers[3] = BitConverter.ToUInt16(bytes, 0);
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteUInt64(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    ulong[] values = wf.Values.OfType<ulong>().ToArray();
                    ushort[] registers = new ushort[values.Length * 4];
                    for (int i = 0; i < values.Length; i++)
                    {
                        byte[] bytes = BitConverter.GetBytes(values[i]);
                        registers[i * 4] = BitConverter.ToUInt16(bytes, 6);
                        registers[i * 4 + 1] = BitConverter.ToUInt16(bytes, 4);
                        registers[i * 4 + 2] = BitConverter.ToUInt16(bytes, 2);
                        registers[i * 4 + 3] = BitConverter.ToUInt16(bytes, 0);
                    }
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                else
                {
                    ulong value = (ulong)wf.Value;
                    byte[] bytes = BitConverter.GetBytes(value);
                    ushort[] registers = new ushort[4];
                    registers[0] = BitConverter.ToUInt16(bytes, 6);
                    registers[1] = BitConverter.ToUInt16(bytes, 4);
                    registers[2] = BitConverter.ToUInt16(bytes, 2);
                    registers[3] = BitConverter.ToUInt16(bytes, 0);
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteSingle(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    float[] values = wf.Values.OfType<float>().ToArray();
                    ushort[] registers = new ushort[values.Length * 2];
                    for (int i = 0; i < values.Length; i++)
                    {
                        byte[] bytes = BitConverter.GetBytes(values[i]);
                        registers[i * 2] = BitConverter.ToUInt16(bytes, 2);
                        registers[i * 2 + 1] = BitConverter.ToUInt16(bytes, 0);
                    }
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                else
                {
                    float value = (float)wf.Value;
                    byte[] bytes = BitConverter.GetBytes(value);
                    ushort high = BitConverter.ToUInt16(bytes, 2);
                    ushort low = BitConverter.ToUInt16(bytes, 0);
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), new ushort[] { high, low });
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteDouble(WriteFormat wf)
        {
            //lock (_lock)
            {
                if (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                {
                    double[] values = wf.Values.OfType<double>().ToArray();
                    ushort[] registers = new ushort[values.Length * 4];
                    for (int i = 0; i < values.Length; i++)
                    {
                        byte[] bytes = BitConverter.GetBytes(values[i]);
                        registers[i * 4] = BitConverter.ToUInt16(bytes, 6);
                        registers[i * 4 + 1] = BitConverter.ToUInt16(bytes, 4);
                        registers[i * 4 + 2] = BitConverter.ToUInt16(bytes, 2);
                        registers[i * 4 + 3] = BitConverter.ToUInt16(bytes, 0);
                    }
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                else
                {
                    double value = (double)wf.Value;
                    byte[] bytes = BitConverter.GetBytes(value);
                    ushort[] registers = new ushort[4];
                    registers[0] = BitConverter.ToUInt16(bytes, 6);
                    registers[1] = BitConverter.ToUInt16(bytes, 4);
                    registers[2] = BitConverter.ToUInt16(bytes, 2);
                    registers[3] = BitConverter.ToUInt16(bytes, 0);
                    _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);
                }
                return GetResult("写入成功", true);
            }
        }

        private Result WriteString(WriteFormat wf)
        {
            //lock (_lock)
            {
                string text = (wf.Length > 0 && wf.Values != null && wf.Values.Count > 0)
                    ? string.Join("", wf.Values.OfType<string>())
                    : (string)wf.Value;

                // 确保字符串长度为偶数
                if (text.Length % 2 != 0)
                {
                    text += " ";
                }

                byte[] bytes = System.Text.Encoding.ASCII.GetBytes(text);
                ushort[] registers = new ushort[bytes.Length / 2];
                Buffer.BlockCopy(bytes, 0, registers, 0, bytes.Length);
                _modbusMaster.WriteMultipleRegisters(_slaveId, wf.Address.CastTo<ushort>(0), registers);

                return GetResult("写入成功", true);
            }

        }
        private Result GetResult(string message, bool isSuccess, int errorCode = 0)
        {
            return new Result()
            {
                IsSuccess = isSuccess,
                Message = message,
                ErrorCode = errorCode
            };
        }
    }



}
