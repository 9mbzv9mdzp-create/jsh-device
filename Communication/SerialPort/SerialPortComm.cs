using Communication.Base;
using Communication.Configs;
using Communication.DataAnnotations;
using System;
using System.IO.Ports;
using System.Linq;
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
                        PortName = Config.COMName,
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
                PortName = Config.COMName, 
            };
            sp.Open();
            return new Result() { IsSuccess = sp.IsOpen, Message = $"{Config.DeviceName}.{Config.COMName}.{Config.BaudRate},打开端口!" };
        }

        public override Result Disconnect()
        {
            sp?.Close(); 
            sp?.Dispose();
            return new Result() { IsSuccess = true, Message = $"{Config.DeviceName}.{Config.COMName}.{Config.BaudRate},关闭端口！" };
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
                var buffer = new byte[2048];
                if (Config.ReadType == 1)
                {
                    info = sp.ReadLine();
                }
                else if (Config.ReadType == 2)
                {
                    info = sp.ReadExisting();
                }
                else
                {
                    sp.Read(buffer, 0, buffer.Length);
                }
                return new ResultFormat() { IsSuccess = true, Results = buffer, Result = info, Message = $"读取成功！" };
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
                else if (Config.WriteType == 2)
                {
                    sp.WriteLine(wf.Address);
                }
                else
                {
                    var sendData = wf.Address.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries)
                        .Select(s => Convert.ToByte(s, 16))
                        .ToArray();
                    sp.Write(sendData, 0, sendData.Length);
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
