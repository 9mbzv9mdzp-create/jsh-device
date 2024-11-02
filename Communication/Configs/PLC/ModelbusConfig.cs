using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.Configs
{
    public class ModelbusConfig : PLCConfig
    {
        public byte Station { get; set; }
        public HslCommunication.Core.DataFormat DataFormat { get; set; }
    }
}
