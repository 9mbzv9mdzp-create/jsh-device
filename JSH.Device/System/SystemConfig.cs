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
        /// 本地数据库配置（SQLite 专属，数据库文件 jsh_device.db 位于程序运行目录，首次启动自动创建）
        /// </summary>
        public SqliteConfig SqliteDBConfig { get; set; } = new SqliteConfig()
        {
            DbFilePath = "jsh_device.db",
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
