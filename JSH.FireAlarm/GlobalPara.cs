using JSH.FireAlarm.Configs;
using JSH.FireAlarm.Tools;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using Utility;

namespace JSH.FireAlarm
{
    public static class GlobalPara
    {
        public static readonly string ConfigPath = Directory.GetCurrentDirectory() + @"\JSH_FireAlarm_Config.json";
        private static SystemConfig config;
        private static WMSHandle wmsApi;
        private static WCSApiHandle wcsApi;
        #region 系统设置
        /// <summary>
        /// 系统配置
        /// </summary>
        public static SystemConfig Config
        {
            get
            {
                if (config == null)
                {
                    try
                    {
                        config = JsonHelper.ReadJson<SystemConfig>(ConfigPath, true);
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show($"组文件配置损坏,\n\r具体信息'{ex.Message}'");
                        return null;
                    }

                }
                return config;
            }

            set
            {
                if (value != null)
                {
                    JsonHelper.WriteJson(value, ConfigPath);
                    config = value;
                }
            }
        }

        public static WMSHandle WMSApi
        {
            get
            { 
                if (wmsApi == null)
                {
                    wmsApi = new WMSHandle(Config.WMSUrlConfig);
                } 
                return wmsApi;
            }
        }
        public static WCSApiHandle WCSApi
        {
            get
            {
                if (wcsApi == null)
                {
                    wcsApi = new WCSApiHandle(Config.WCSUrlConfig);
                }
                else
                {
                    wcsApi.URL = Config.WCSUrlConfig;
                }
                return wcsApi;
            }
        }
        #endregion
        /// <summary>
        /// 当有火警信息时，则会添加到该集合
        /// </summary>
        public static HashSet<string>  StroageAlarmSL { get; set; } = new HashSet<string>();

        public static bool WMSTestConnection()
        {
            return WMSApi.GetWmsSysTime().Success;
        }

        public static bool WCSTestConnection()
        {
            return WCSApi.CheckHeart().IsSuccess;
        }
    }
}
