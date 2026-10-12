using SqlSugar;

namespace  DataBase.Entity
{
    /// <summary>
    /// 通信类型
    /// 1数据库，2 plc，3扫码枪
    /// </summary>
    public enum DeviceType
    {
        无 = 0,
        DataBase = 1,
        PLC = 2,
        Scanner = 3,
    }
    /// <summary>
    /// 用于设备下的装置进行通信的配置，一个设备下包含多个装置配置
    /// </summary>
    public class wcs_device_config_detail   
    {  
        /// <summary> 
        /// 关联编号
        /// </summary>
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int Id { get; set; }
     
        /// <summary>
        /// 0:无
        /// 1:数据库
        /// 2:PLC
        /// 3:扫码枪
        /// </summary>
        public DeviceType ConfigType { get; set; } 

        public string Description { get; set; }
        /// <summary>
        /// 配置的Json串
        /// </summary>
        public string ConfigData { get; set; } = "{}";
         
    }

 
}
