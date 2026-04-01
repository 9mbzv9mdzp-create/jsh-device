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
        [LDescription("S7200=0,S7200Smart=2,S7300=10,S7400=20,S71200=30,S71500=40")]
        public S7.Net.CpuType SiemensCPU { get; set; }
        public byte Slot { get; set; }
        public byte Rack { get; set; }

   
    }
}
