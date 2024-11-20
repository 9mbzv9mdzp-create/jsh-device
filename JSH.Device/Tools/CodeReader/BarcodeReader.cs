using Communication.Configs;
using Communication.Interface;
using Communication.TCP;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.CodeReader
{
    public abstract class BarcodeReader : ILog
    {
      
        protected readonly TCPClientComm tcc;
        public event Action<object, LogEventArgs> Log;
        public TCPClientConfig Config { get; private set; }
        public bool ReadStart { get; set; }
        public bool EndStart { get; set; }
        public int BarcodeLength { get; set; } = 9;
        public bool IsConnected { get; set; }
        public string Barcode { get; set; } 
        public BarcodeReader(TCPClientConfig tcpConfig)
        {
            Config = tcpConfig;
            tcc = new TCPClientComm(tcpConfig);
            if (tcc.UseAsync)
                tcc.OnAsyncReceivedData += Tcc_OnAsyncReceivedData;
        }
        public bool Connection(out string msg)
        {
            var result = tcc.Connect();
            msg = result.Message;
            return result.IsSuccess;
        }
        public bool Disconnection()
        {
            return tcc.Disconnect().IsSuccess;
        }
        public abstract string ReadCode();
        public abstract Task<string> ReadCodeAsync();
        private void Tcc_OnAsyncReceivedData(object sender, object data)
        {

        }
        protected void ShowMsg(string msg, int errorCode = 0, InfoLevel level = InfoLevel.Information)
        {

            Log?.Invoke(this, new LogEventArgs()
            {
                LogName = tcc.DeviceName,
                ErrorCode = errorCode,
                Level = level,
                Message = msg
            });
        }
    }
}
