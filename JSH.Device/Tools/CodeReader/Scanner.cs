using Communication.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Utility;

namespace JSH.Device.Tools.CodeReader
{
    public class Scanner : BarcodeReader
    {
        public Scanner(TCPClientConfig tcpConfig) : base(tcpConfig)
        {
        }
        /// <summary>
        /// 触发扫码
        /// </summary>
        public void SendScanOn()
        {
            SendString("LON\n");
        }
        /// <summary>
        /// 关闭扫码
        /// </summary>
        public void SendScanOff()
        {
            SendString("LOFF\n");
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
                Thread.Sleep(250 + i * 1000);
                code = ReadStr().Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "");
                ShowMsg($"第[{i + 1}]次获取条码[{code}]");
                if (code.ToLower().Contains("ng"))
                {
                    code = string.Empty;
                }
                SendScanOff();
            }
            SendScanOff();
            return code.Length > 9 ? code.Substring(0, 9) : code;
        }

        public override Task<string> ReadCodeAsync()
        => Task.Run(() => ReadCode());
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
    }
}
