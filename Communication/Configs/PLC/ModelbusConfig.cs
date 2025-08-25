using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.Configs
{
    public class ModelbusConfig : PLCConfig
    {
        [LDisplayName("站号")]
        public byte Station { get; set; }
        [LDisplayName("数据格式")]
        public HslCommunication.Core.DataFormat DataFormat { get; set; }
    }
}
