 
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using JSH.Device.Tools.MQTT;
using JSH.FireAlarm.Tools.PropertyGird;

namespace JSH.FireAlarm.Configs
{
    public class SystemConfig
    {
        [Category("系统配置|基础设置")]
        [DisplayName("开机自启")]
        public bool EnableStratUp { get; set; }
        [Category("系统配置|基础设置")]
        [DisplayName("人工介入，自动注销(分钟)")]
        public int MansualInvoResetTime { get; set; } = 60;
        #region WMS通讯配置

        [Category("WMS配置|通讯地址")]
        [DisplayName("WMS通讯地址")]
        [Button("测试连接", nameof(GlobalPara.WMSTestConnection), typeof(GlobalPara))]
        public string WMSApiUrl { get; set; }
        [Category("WMS配置|接口地址")]
        [DisplayName("WMS接口地址")]
        public WMSUrlConfig WMSUrlConfig { get; set; }
        #endregion

        #region WCS通讯配置 
        [Category("WCS配置|通讯地址")]
        [DisplayName("WCS通讯地址")]
        [Button("测试连接", nameof(GlobalPara.WCSTestConnection), typeof(GlobalPara))]
        public string WCSApiUrl { get; set; }


        [Category("WCS配置|接口地址")]
        [DisplayName("WCS接口地址")]
        public WCSUrlConfig WCSUrlConfig { get; set; }
        #endregion


        #region MQTT通讯配置
        [Category("MQTT配置|通讯设置")]
        public MQTTConfig DTSConfig { get; set; }

        #endregion

        /// <summary>
        /// 登录方式
        /// 1 账号密码
        /// 2 刷卡
        /// </summary>
        [Browsable(false)]
        public int LoginType { get; set; }

    }
}
