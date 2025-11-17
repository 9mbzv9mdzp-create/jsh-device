using Communication.Configs;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device
{
    public class SystemConfig
    {
        public string SystemName { get; set; } = "JSH 单机控制系统";
        /// <summary>
        /// 操作超时，(分钟)
        /// </summary>
        public int OperationTimeout { get; set; } = 3;
        /// <summary>
        /// wcs数据库配置
        /// </summary>
        public DBConfig LocalDBConfig { get; set; } = new Communication.Configs.DBConfig()
        {
            DbIp = "127.0.0.1",
            DbName = "jsh_device",
            DbPort = 3306,
            DbPassWord = "root",
            DbUserName = "root",
            DbType = Communication.Configs.DBType.MySql,
        };
        /// <summary>
        /// 菜单显示
        /// </summary>

        public string MenuList { get; set; } = "1,2,3,4,5,6,7,8,9";
        [DisplayName("WCS接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")] 
        public string WCSURL { get; set; }

        [DisplayName("FMS接口地址")]
        [Description("地址格式:http://192.168.78.179:8029/")]
        public string FMSURL { get; set; }

        public string WebSocketLog { get; set; } = "ws://127.0.0.1:9588";
        /// <summary>
        /// 信息字体大小
        /// </summary>
        public double InfoFontSize { get; set; }

        public string LangSelected { get; set; }

        /// <summary>
        /// 记录上个软件 生成时间
        /// </summary>
        [Browsable(false)]
        public string CacheGenerateTime { get; set; }
    }
}
