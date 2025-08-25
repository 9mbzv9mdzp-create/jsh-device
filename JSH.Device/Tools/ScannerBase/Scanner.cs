using Communication.Configs;
using Communication.TCP;
using Sygole.RfidReader;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using Utility;

namespace JSH.Device.Tools.ScannerBase
{
    public class Scanner : BarcodeReader
    {
        protected TCPClientComm tcc;
        public new TCPClientConfig Config => base.Config as TCPClientConfig;
        public override bool IsConnected { get => tcc.IsConnected; protected set => base.IsConnected = value; }
        public Scanner(TCPConfig tcpConfig) : base(tcpConfig)
        {
            if (tcpConfig is TCPClientConfig c)
            {
                tcc = new TCPClientComm(c);
            }
            else
            {
                throw new Exception($"传入错误的配置类型`{tcpConfig.GetType()}`");
            }

        }
        /// <summary>
        /// 触发扫码
        /// </summary>
        public void SendScanOn()
        {
            SendString("LON");
        }
        /// <summary>
        /// 关闭扫码
        /// </summary>
        public void SendScanOff()
        {
            SendString("LOFF");
        }

        public bool SendString(string str)
        {
            return tcc.Write(new Communication.WriteFormat()
            {
                Address = str
            }).IsSuccess;
        }
        public override string ReadCode()
        {
            string code = "";
            //读取五次
            for (int i = 0; i < 5; i++)
            {
                if (!string.IsNullOrWhiteSpace(code) && !code.ToLower().Contains("ng"))
                {
                    break;
                }
                if (!tcc.IsConnected)
                {
                    tcc.Connect();
                    ShowMsg($"扫码枪重连[{i + 1}]");
                }
                SendScanOn();
                Thread.Sleep(250 + i * 100);
                code = ReadStr().Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "");
                ShowMsg($"第[{i + 1}]次获取条码[{code}]");
                if (IsDuplicated(code) || code.ToLower().Contains("ng"))
                {
                    code = string.Empty;
                }
                SendScanOff();
            }
            SendScanOff();
            return code.Length > 9 ? code.Substring(0, 9) : code;
        }

        /// <summary>
        /// 判断条码是否重复 比如 ABC123456ABC123456 这个为true 
        /// </summary>
        /// <param name="code"></param>
        /// <returns></returns>
        static bool IsDuplicated(string code)
        {
            if (string.IsNullOrEmpty(code)) return false;
            return Regex.IsMatch(code, @"^(.*?)\1+$");
        }
        /// <summary>
        /// 读取结果
        /// </summary>
        /// <returns></returns>
        public string ReadStr()
        {
            try
            {
                return tcc.Read();
            }
            catch (Exception ex)
            {
                ShowMsg($"读取错误:{ex.GetExceptionString()}");
                return string.Empty;
            }

        }

        public override bool Connection(out string msg)
        {
            if (tcc.IsConnected)
            {
                msg = $"{Config}已经连接成功！";
                return true;
            }
            try
            {
                var result = tcc.Connect();
                msg = result.Message;
                IsConnected = tcc.IsConnected;
                return result.IsSuccess;
            }
            catch (Exception ex)
            {
                msg = ex.Message;
                return false;
            }
        }
        public override bool Disconnection()
        {
            IsConnected = false;
            return tcc.Disconnect().IsSuccess;
        }
    }

    public class Fullscanner : Scanner
    {
        public Fullscanner(TCPConfig tcpConfig) : base(tcpConfig)
        {
        }

        public override string ReadCode()
        {
            string code = "";
            //读取五次
            for (int i = 0; i < 5; i++)
            {
                if (!string.IsNullOrWhiteSpace(code))
                {
                    break;
                }
                if (!tcc.IsConnected)
                {
                    tcc.Connect();
                    ShowMsg($"扫码枪重连[{i + 1}]");
                }
                SendScanOn();
                Thread.Sleep(250 + i * 1000);
                code = ReadStr().Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "");
                ShowMsg($"第[{i + 1}]次获取条码[{code}]");
                SendScanOff();
            }
            SendScanOff();
            return code;//.Length > 9 ? code.Substring(0, 9) : code;
        }
    }
}
