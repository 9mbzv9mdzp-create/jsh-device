using Communication.Configs;
using Communication.TCP;
using Sygole.RfidReader;
using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Diagnostics;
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
        public int Status { get; set; }
        protected TCPClientComm tcc;
        public new TCPClientConfig Config => base.Config as TCPClientConfig;
        public override bool IsConnected { get => tcc!= null && tcc.IsConnected; protected set => base.IsConnected = value; }
        private string tempCode = string.Empty;
        /// <summary>
        /// 回调线程与读取线程共享的完成标志，必须 volatile 保证跨线程可见性
        /// </summary>
        private volatile bool callBackDone = false;
        public Scanner(TCPConfig tcpConfig) : base(tcpConfig)
        {
            if (!(tcpConfig is  TCPClientConfig c))
            {
                throw new Exception($"传入错误的配置类型`{tcpConfig.GetType()}`");
            }
            tcc = new TCPClientComm(c);
            // 取决于 UseAsync 是否启用：为 true 时连接后自动监听服务端推送，触发异步回调
            if (tcc.UseAsync)
            {
                tcc.OnAsyncReceivedData += Tcc_OnAsyncReceivedData;
            }
        }

        /// <summary>
        /// TCPClientComm 异步回调：按帧拼接缓存，避免条码被 TCP 分帧截断。
        /// 以 \n / \r 结尾视为一帧完成；枪不带结尾符时按长度兜底（512 足够常规条码）
        /// </summary>
        private void Tcc_OnAsyncReceivedData(object sender, object e)
        {
            string data = e?.ToString();
            if (string.IsNullOrEmpty(data))
            {
                return;
            }
            tempCode += data;
            if (tempCode.EndsWith("\n") || tempCode.EndsWith("\r") || tempCode.Length >= 512)
            {
                callBackDone = true;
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
            if (Config.UseAsync)
            { 
                tempCode = string.Empty;
                int failCount = 0;
                callBackDone = false;
                if (!tcc.IsConnected)
                {
                    tcc.Connect();
                }
                SendScanOn();
                var startTime = DateTime.Now;
                while (true)
                {
                    // 超时判断：已耗时(毫秒) 超过配置的接收超时(毫秒)
                    if ((DateTime.Now - startTime).TotalMilliseconds > Config.ReceiveTimeOut)
                    {
                        SendScanOff();
                        return string.Empty;
                    }
                    if (!callBackDone)
                    {
                        Thread.Sleep(500);
                        continue;
                    }
                    if (failCount > 3)
                    {
                        SendScanOff();
                        return string.Empty;
                    }
                    code = tempCode.Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "");

                    if (IsDuplicated(code) || string.IsNullOrWhiteSpace(code) || code.ToLower().Contains("ng") || code.ToLower().Contains("error"))
                    {
                        tempCode = string.Empty;
                        callBackDone = false;
                        failCount++;
                        // 先关枪再重新触发，避免重复 LON 被忽略
                        SendScanOff();
                        SendScanOn();
                    }
                    else
                    {
                        SendScanOff();
                        return code;
                    }
                    Thread.Sleep(500);
                }
            }
            else
            {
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
                    Thread.Sleep(800 + i * 200);
                    code = ReadStr().Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "");
      
                    ShowMsg($"第[{i + 1}]次获取条码[{code}]");

                    if (IsDuplicated(code) || string.IsNullOrWhiteSpace(code) || code.ToLower().Contains("ng") || code.ToLower().Contains("error"))
                    {
                        code = string.Empty;
                        // 关枪停止当前扫描，下次循环重新触发，避免无效时断开 TCP 的高昂重连
                        SendScanOff();
                        continue;
                    }
                }
            }
            SendScanOff();

            return code;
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
            //if (tcc.IsConnected)
            //{
            //    msg = $"{Config}已经连接成功！";
            //    return true;
            //}
            try
            {
                var result = tcc.Connect();
                msg = result.Message;
                IsConnected = tcc.IsConnected;
                return result.IsSuccess;
            }
            catch (Exception ex)
            {
                msg = $"{this},连接错误：{ex.Message}";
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
