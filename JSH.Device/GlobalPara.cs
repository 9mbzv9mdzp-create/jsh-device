using Communication;
using Communication.Configs;
using DataBase.DAL;
using DataBase.Entity;
using Helper;
using JSH.Device.Tools.Helper;
using Microsoft.Extensions.DependencyInjection;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using Utility;
using Utility.Event;
using EventManager = Utility.Event.EventManager;

namespace JSH.Device
{
    public static  class GlobalPara
    {
        private static readonly string ConfigPath = Directory.GetCurrentDirectory() + @"\JSH_Device_Config.json"; 
        private static SystemConfig config;
        private static WCSApiHelper wcsApiHelper;
        private static FMSApiHelper httpHelper;
        private static LanguageManager languageManager;
        private static EventManager eventManager;
        #region 登录

        /// <summary>
        /// 是否登录
        /// </summary>
        public static bool IsLogin { get; set; }
        /// <summary>
        /// 记录上次动作的时间
        /// </summary>
        public static DateTime LastMotionTime { get; set; }
        /// <summary>
        /// 登录超时(单位秒)
        /// </summary>
        //public static int TimeoutValue { get; set; } = 3;
        /// <summary>
        /// 登录/注销时发生
        /// </summary>
        public static Action<bool> OnLogin { get; set; } 
        #endregion
        #region 页面导航

        /// <summary>
        /// 页面导航用的缓存tag
        /// </summary>
        public static string CachePageTag { get; set; } =string.Empty;

        /// <summary>
        /// 登录页面 默认为1
        /// </summary>
        public static Action<string> NavigateView { get; set; }
        /// <summary>
        /// 导航至指定页面，并且赋值Tag
        /// </summary>
        public static Action<string,object> NavigateViewPara { get; set; }
        /// <summary>
        /// 页面导航回退
        /// </summary>
        public static Action NagigateBack { get; set; }

        /// <summary>
        /// 显示小提示 参数：标题，内容
        /// bool--true:保存操作信息，false:不保存
        /// </summary>
        public static Action<string,string,bool> ShowSnackbar { get; set; }
        public static Action<string> LogOperation { get; set; }
        #endregion
        #region 系统设置
        public static LanguageManager LanguageManager
        {
            get
            {
                if (languageManager == null)
                {
                    languageManager = new LanguageManager("JSH.Device.Resources.Language.Lang",typeof(JSH.Device.MainWindow).Assembly);
                }
                return languageManager; 
            }
            set => languageManager = value;

        }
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
                        if (!string.IsNullOrWhiteSpace(config.LangSelected))
                        {
                            LanguageManager.ChangeLanguage(new System.Globalization.CultureInfo(config.LangSelected));
                        }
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
        #endregion


        #region 数据库相关

        public static BaseDataAccess BaseDA { get; set; }
        public static CATLMesDataAccess CATLDA { get; set; }


        #endregion


        /// <summary>
        /// 事件系统
        /// </summary>
        public static EventManager EventManager
        {
            get
            {
                if (eventManager == null)
                {
                    eventManager = new EventManager();
                }
                return eventManager;
            }
        }

        public static WCSApiHelper WCSApi
        {
            get
            {
           
                if (wcsApiHelper == null)
                {
                    wcsApiHelper = new WCSApiHelper(Config.WCSURL);
                }
                wcsApiHelper.URL = Config.WCSURL;
                return wcsApiHelper;
            }
        }
        public static FMSApiHelper FMSApi
        {
            get
            {

                if (httpHelper == null)
                {
                    httpHelper = new FMSApiHelper(Config.FMSURL);
                }
                httpHelper.URL = Config.FMSURL;
                return httpHelper;
            }
        }
    

        public static void SaveCaheTime()
        {
            var mw = ((MainWindow)Application.Current.MainWindow);
            Config.CacheGenerateTime = mw.GenerateTime;
            Config = Config;
            mw.ProgramInfo(); 
        }
        /// <summary>
        /// 未登录或者登陆超时，自动跳转至登录页面
        /// </summary>
        /// <returns></returns>
        public static bool TimeoutAutoNav()
        {
            if (!IsLogin || (DateTime.Now - LastMotionTime).TotalMinutes > Config.OperationTimeout)
            {
                ShowSnackbar?.Invoke("登录超时", "长时间未操作，自动注销，请重新登录！", true);
                NavigateView?.Invoke("1");
                return true; 
            }
            return false;
        }
    }

  
}
