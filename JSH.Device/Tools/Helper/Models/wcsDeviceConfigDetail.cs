namespace JSH.Device.Tools.Helper.Models
{
    /// <summary>
    /// 装置类型
    /// 1数据库，2 plc，3扫码枪,4 RFID_modbus 5 RFID_TCP
    /// </summary>
    public enum DeviceType
    {
        无 = 0,
        DataBase = 1,
        PLC = 2,
        Scanner = 3,
        RFID_Modbus = 4,
        RFID_TCP = 5,
    }
    /// <summary>
    /// 用于设备下的装置进行通信的配置，一个设备下包含多个装置配置
    /// </summary>
    public class wcsDeviceConfigDetail 
    {  
        /// <summary> 
        /// 与<see cref="sysAreaNode.sanDID"/>关联
        /// </summary>
        public int Id { get; set; }
     
        /// <summary>
        /// 0:无
        /// 1:数据库
        /// 2:PLC
        /// 3:扫码枪
        /// 4:RFID_mod
        /// 5:RFOD_TCP
        /// </summary>
        public DeviceType ConfigType { get; set; } 

        public string Description { get; set; }
        /// <summary>
        /// 配置的Json串
        /// </summary>
        public string ConfigData { get; set; } = "{}";
         
    }

 
}
