using Communication.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Net.Sockets; 
using NModbus; 

namespace Communication.PLC
{
    public sealed class OmronPLC : PLCBase
    {
        private IModbusMaster modbus;
        private TcpClient tcpClient;

        private new OmronConfig Config => base.Config as OmronConfig;

        public OmronPLC() { }
        public OmronPLC(OmronConfig config) : base(config) { }
        public override Result Connect()
        {
            try
            {
                tcpClient?.Close();
                tcpClient = new TcpClient();
                tcpClient.ReceiveTimeout = Config.ReceiveTimeOut;
                tcpClient.SendTimeout = Config.ConnectTimeOut;
                tcpClient.Connect(Config.IP, Config.Port); // 通常 502

                var factory = new ModbusFactory();
                modbus = factory.CreateMaster(tcpClient);

                return GetReuslt($"{Config.IP}:{Config.Port} 连接成功!", true);
            }
            catch (Exception ex)
            {
                return GetReuslt(ex.Message, false);
            }

        }

        public override Result Disconnect()
        {
            tcpClient?.Close();
            tcpClient = null;
            modbus = null;
            return GetReuslt($"{Config.IP}:{Config.Port} 断开连接");
        }
        private ushort ParseAddress(string address)
        {
            return (ushort)(ushort.Parse(address) - 1);
        }

        public override ResultFormat Read(ReadFormat fb)
        {
            if (fb == null)
                return new ResultFormat { IsSuccess = false, Message = "空读取参数" };

            if (!CheckPingTimeout(out var result))
                return new ResultFormat(result);

            ushort length = fb.Length == 0 ? (ushort)1 : fb.Length;
            byte slaveId = Config.SlaveId; // Modbus 从站号

            try
            {
                switch (fb.TypeCode)
                {
                    case AddressType.Boolean:
                        {
                            var coils = modbus.ReadCoils(slaveId, ParseAddress(fb.Address), length);
                            return new ResultFormat
                            {
                                TypeCode = fb.TypeCode,
                                Result = coils[0],
                                Results = length > 1 ? coils : null,
                                IsSuccess = true
                            };
                        }

                    case AddressType.Int16:
                        {
                            var regs = modbus.ReadHoldingRegisters(slaveId, ParseAddress(fb.Address), length);
                            short[] values = regs.Select(r => (short)r).ToArray();
                            return new ResultFormat
                            {
                                TypeCode = fb.TypeCode,
                                Result = values[0],
                                Results = length > 1 ? values : null,
                                IsSuccess = true
                            };
                        }

                    case AddressType.UInt16:
                        {
                            var regs = modbus.ReadHoldingRegisters(slaveId, ParseAddress(fb.Address), length);
                            return new ResultFormat
                            {
                                TypeCode = fb.TypeCode,
                                Result = regs[0],
                                Results = length > 1 ? regs : null,
                                IsSuccess = true
                            };
                        }

                    case AddressType.Int32:
                        {
                            var regs = modbus.ReadHoldingRegisters(slaveId, ParseAddress(fb.Address), (ushort)(length * 2));
                            int[] values = regs
                                .Select((v, i) => i % 2 == 0
                                    ? (int)((regs[i] << 16) | regs[i + 1])
                                    : 0)
                                .Where((_, i) => i % 2 == 0)
                                .ToArray();

                            return new ResultFormat
                            {
                                TypeCode = fb.TypeCode,
                                Result = values[0],
                                Results = length > 1 ? values : null,
                                IsSuccess = true
                            };
                        }

                    default:
                        return new ResultFormat { IsSuccess = false, Message = "Modbus 未实现该类型" };
                }
            }
            catch (Exception ex)
            {
                return new ResultFormat { IsSuccess = false, Message = ex.Message };
            }
        }


        public override Result Write(WriteFormat wf)
        {
            if (wf == null)
                return new Result { IsSuccess = false, Message = "空写入参数" };

            if (!CheckPingTimeout(out var result))
                return result;

            byte slaveId = Config.SlaveId;

            try
            {
                switch (wf.TypeCode)
                {
                    case AddressType.Boolean:
                        modbus.WriteSingleCoil(slaveId, ParseAddress(wf.Address), Convert.ToBoolean(wf.Value));
                        break;

                    case AddressType.Int16:
                        modbus.WriteSingleRegister(slaveId, ParseAddress(wf.Address), (ushort)(short)wf.Value);
                        break;

                    case AddressType.UInt16:
                        modbus.WriteSingleRegister(slaveId, ParseAddress(wf.Address), (ushort)wf.Value);
                        break;

                    case AddressType.Int32:
                        {
                            int val = (int)wf.Value;
                            ushort[] regs =
                            {
                    (ushort)(val >> 16),
                    (ushort)(val & 0xFFFF)
                };
                            modbus.WriteMultipleRegisters(slaveId, ParseAddress(wf.Address), regs);
                            break;
                        }

                    default:
                        return GetReuslt("Modbus 未实现该写类型", false);
                }

                return GetReuslt("写入成功", true);
            }
            catch (Exception ex)
            {
                return GetReuslt(ex.Message, false);
            }
        }

    }


}
