using System.ComponentModel;

namespace Communication.Configs
{
    public abstract class ConfigBase
    {
        [Category("基础配置|基础配置")]
        public string DeviceName { get; set; }
 
    }


   
}
