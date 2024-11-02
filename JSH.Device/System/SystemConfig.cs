using Communication.Configs;
using System;
using System.Collections.Generic;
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
        /// 信息字体大小
        /// </summary>
        public double InfoFontSize { get; set; }

    }
}
