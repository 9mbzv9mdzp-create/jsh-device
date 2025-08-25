using System.ComponentModel;

namespace Communication.Configs
{
    public abstract class ConfigBase
    {
        [LDisplayName("设备名称")] 
        public string DeviceName { get; set; }
        [LDisplayName("启用")]
        public bool Enanble { get; set; }=true;
 
    }


   
}
