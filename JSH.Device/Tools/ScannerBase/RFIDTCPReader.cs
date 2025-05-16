using Communication.Configs; 
using Sygole.RfidReader;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Utility;
using Utility.Extensions;

namespace JSH.Device.Tools.ScannerBase
{
    internal class RFIDTCPReader : BarcodeReader
    {

        /*
         这里用到的 dll是
            Sygole.RfidReader.dll
         */
        RfidReader reader = new  RfidReader();
        public new ModelbusConfig Config => base.Config as ModelbusConfig;
        public override bool IsConnected { get; protected set; }
        public RFIDTCPReader(TCPConfig tcpConfig) : base(tcpConfig)
        {
            if (tcpConfig is ModelbusConfig c)
            {
                return;
            }
            throw new Exception($"传入错误的配置类型`{tcpConfig.GetType()}`");
        }
        public override bool Connection(out string msg)
        {
            if (IsConnected)
            {
                msg = $"{Config}已经连接成功！";
                return true;
            }
            var result = reader.Connect(Config.IP, Config.Port);
            msg = $"连接{result.GetBoolString()}";
            IsConnected = result;
            return result;
        }

        public override string ReadCode()
        { 
            byte[] datas_r = new byte[15];//这里的大小等于PDA写入的大小
            string code = string.Empty;
            for (int i = 0; i < 5; i++)
            {
                var result = reader.ReadBytes(Config.Station, 0, 0, 15, ref datas_r);//这里同理，起始地址为0-35
                code = Encoding.UTF8.GetString(datas_r).Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "").Trim();
                ShowMsg($"第[{i + 1}]次获取条码[{code}]");
                if (result == Status_enum.SUCCESS)
                {
                    ShowMsg($"读取站号[{Config}]数据成功:{Encoding.UTF8.GetString(datas_r)}");
                    if (!string.IsNullOrWhiteSpace(code) && !code.ToLower().Contains("ng"))
                    {
                        break;
                    }
                }
                else
                {
                    ShowMsg($"读取[{Config}]数据失败{result}");
                }
            } 
            return code;
        }


        public override bool Disconnection()
        {
            IsConnected = false;
            reader.DisConnect();
            reader.Dispose();
            return  true;
        }
    }
} 
