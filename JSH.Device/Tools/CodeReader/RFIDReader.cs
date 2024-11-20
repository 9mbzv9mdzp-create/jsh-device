using Communication.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.CodeReader
{
    public class RFIDReader : BarcodeReader
    {
        public RFIDReader(TCPClientConfig tcpConfig) : base(tcpConfig)
        {
        }

        public override string ReadCode()
        {
            throw new NotImplementedException();
        }

        public override Task<string> ReadCodeAsync()
        {
            throw new NotImplementedException();
        }
    }
}
