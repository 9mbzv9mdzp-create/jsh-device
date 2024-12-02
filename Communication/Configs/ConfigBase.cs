using System.ComponentModel;

namespace Communication.Configs
{
    public abstract class ConfigBase
    {
        [DisplayName("设备名称")] 
        public string DeviceName { get; set; }
        [DisplayName("启用")]
        public bool Enanble { get; set; }=true;
 
    }


   
}
