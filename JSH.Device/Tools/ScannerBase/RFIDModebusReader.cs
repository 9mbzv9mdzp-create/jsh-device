using Communication.Configs;
using SG_MODBUS_TCP;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Utility.Extensions; 

namespace JSH.Device.Tools.ScannerBase
{
    internal class RFIDModebusReader : BarcodeReader
    {
        /*
         这里用到的两个dll是
            NModbus4.dll
            SG_MODBUS_TCP.dll
         */
        SG_MODBUS_TCP.Modbus_TCP modbus = new Modbus_TCP();
        public new ModelbusConfig Config => base.Config as ModelbusConfig;
        public override bool IsConnected { get  ; protected set  ; }
        public RFIDModebusReader(TCPConfig tcpConfig) : base(tcpConfig)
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
            var result = modbus.Connect(Config.IP, Config.Port);
            msg = $"连接{result.GetBoolString()}";
            IsConnected = result;
            return result;
        }
         
        public override string ReadCode()
        {
            int index = Config.Station;
            byte[] datas_r = new byte[15];//这里的大小等于PDA写入的大小
            string code =string .Empty;
            for (int i = 0; i < 5; i++)
            {
                var result = modbus.ReadData(Config.Station, (ushort)0, 15, ref datas_r);//这里同理，起始地址为0-35
                code = Encoding.UTF8.GetString(datas_r).Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "").Trim();
                ShowMsg($"第[{i + 1}]次获取条码[{code}]"); 
                if (result == Status_enum.SUCCESS)
                { 
                    ShowMsg($"读取站号[{index}]数据成功:{Encoding.UTF8.GetString(datas_r)}");
                    if (!string.IsNullOrWhiteSpace(code) && !code.ToLower().Contains("ng"))
                    {
                        break;
                    }
                }
                else
                {
                    ShowMsg($"读取[{index}]数据失败{result}"); 
                }
            }
            return code;
        }

 
        public override bool Disconnection()
        {
           IsConnected = false;
           return modbus.Disconnect();
        }
    }
}
