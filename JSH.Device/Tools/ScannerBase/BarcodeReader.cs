using Communication.Configs;
using Communication.Interface;
using Communication.TCP;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.ScannerBase
{
    public abstract class BarcodeReader : ILog
    {
       
        public event Action<object, LogEventArgs> Log;
        public TCPConfig Config { get; private set; }
        public bool ReadStart { get; set; }
        public bool ReadEnd { get; private set; }
        public int BarcodeLength { get; set; } = 9;
        public virtual bool IsConnected { get;protected set; }
        public string Barcode { get; set; } 
        public BarcodeReader(TCPConfig tcpConfig)
        {
            Config = tcpConfig;
         
        }
        public abstract bool Connection(out string msg);
        public abstract bool Disconnection();
        public abstract string ReadCode();
        public void Init()
        {
            ReadStart = false;
            ReadEnd = false;
            Barcode = string.Empty;
        }

        public void Run()
        {
            if (!ReadStart)
            {
                ReadStart = true;
                Task.Run(() =>
                {

                    Barcode = ReadCode();
                    ReadEnd = true;
                    ReadStart = false;
                });
            }


        }

        protected void ShowMsg(string msg, int errorCode = 0, InfoLevel level = InfoLevel.Information)
        {

            Log?.Invoke(this, new LogEventArgs()
            {
                LogName = Config.DeviceName,
                ErrorCode = errorCode,
                Level = level,
                Message = msg
            });
        }
    }
}
