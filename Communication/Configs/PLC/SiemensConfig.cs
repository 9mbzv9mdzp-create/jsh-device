using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.Configs
{
    public class SiemensConfig : PLCConfig
    {
        public HslCommunication.Profinet.Siemens.SiemensPLCS SiemensPLCS { get; set; }
        public byte Slot { get; set; }
        public byte Rack { get; set; }


    }
}
