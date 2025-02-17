using Communication.Base;
using Communication.Configs;
using Communication.DataAnnotations;
using System;
using System.IO.Ports;
using Utility;

namespace Communication.SerialPortm
{
    [DependOn(typeof(SerialConfig))]
    public class SerialPortComm : CommunicationBase
    {
        public new SerialConfig Config => base.Config as SerialConfig;
        private SerialPort sp;

        /// <summary>
        /// 封装的<see cref="Read(ReadFormat)"/>和<see cref="Write(WriteFormat)"/>不够用时，就直接用这个属性吧。 
        /// </summary>
        public SerialPort SerialPort
        { 
            get
            {
                if (sp == null)
                { 
                    sp = new SerialPort()
                    {
                        BaudRate = Config.BaudRate,
                        Parity = Config.Parity,
                        StopBits = Config.StopBits,
                        WriteTimeout = Config.WriteTimeout,
                        ReadTimeout = Config.ReadTimeout,
                        PortName = Config.PortName, 
                    };
                } 
                return sp;
            }
        }
        public override bool IsConnected => SerialPort.IsOpen;
        public SerialPortComm() { }
        public SerialPortComm(SerialConfig config) : base(config)
        {

        }
        public override Result Connect()
        {
            
            sp?.Close();
            sp?.Dispose();
            sp = new SerialPort()
            {
                BaudRate = Config.BaudRate,
                Parity = Config.Parity,
                StopBits = Config.StopBits,
                WriteTimeout = Config.WriteTimeout,
                ReadTimeout = Config.ReadTimeout,
                PortName = Config.COMNmae, 
            };
            sp.Open();
            return new Result() { IsSuccess = sp.IsOpen, Message = $"{Config.DeviceName}.{Config.PortName}.{Config.COMNmae}.{Config.BaudRate},打开端口!" };
        }

        public override Result Disconnect()
        {
            sp?.Close();
            sp?.Close();
            sp?.Dispose();
            return new Result() { IsSuccess = true, Message = $"{Config.DeviceName}.{Config.PortName}.{Config.COMNmae}.{Config.BaudRate},关闭端口！" };
        }
        public override string Read() => Read(fb: null).Result?.ToString();
        public override string Read(string cmd)
        {
            Write(cmd);
            return Read();
        }
        public override ResultFormat Read(ReadFormat fb)
        {
            try
            {
                if (sp == null)
                {
                    return new ResultFormat() { IsSuccess = false, Message = "未连接，请先建立连接！" };
                }
                string info = string.Empty;
                if (Config.ReadType == 1)
                {

                    info = sp.ReadLine();
                }
                else
                {
                    info = sp.ReadExisting();
                }
                return new ResultFormat() { IsSuccess = true, Result = info, Message = $"读取成功！" };
            }
            catch (Exception ex)
            {
                return new ResultFormat() { IsSuccess = false, Message = $"读取错误\r\n{ex.GetExceptionString()}！" };
            }
        }
        public override Result Write(string value)=> Write(new WriteFormat() { Address = value });
        public override Result Write(WriteFormat wf)
        {
            try
            {
                if (sp == null)
                {
                    return new ResultFormat() { IsSuccess = false, Message = "未连接，请先建立连接！" };
                }
                 
                if (Config.WriteType == 1)
                { 
                     sp.Write(wf.Address);
                }
                else
                {
                     sp.WriteLine(wf.Address);
                }
                return new Result() { IsSuccess = true, Message = $"写入成功！值: {wf.Address}！" };
            }
            catch (Exception ex)
            {
                return new Result() { IsSuccess = false, Message = $"写入错误\r\n{ex.GetExceptionString()}！" };
            }
        }
    }
}
