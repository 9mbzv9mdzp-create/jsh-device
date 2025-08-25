using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.Configs
{
    public class SiemensConfig : PLCConfig
    {
        [LDisplayName("西门子PLC类型")]
        [LDescription("S1200=1,S300=2,S400=3,S1500=4,S200Smart=5,S200=6")]
        public HslCommunication.Profinet.Siemens.SiemensPLCS SiemensPLCS { get; set; }
        public byte Slot { get; set; }
        public byte Rack { get; set; }

   
    }
}
