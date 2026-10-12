using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class sys_catl_user_from
    { 


        /// <summary>
        /// 用户来源主题
        /// </summary>
        public string Title { get; set; }

        /// <summary>
        /// 获取用户接口方式 (GET/POST等)
        /// </summary>
        public string GetUserAPIType { get; set; }

        /// <summary>
        /// 获取用户接口地址
        /// </summary>
        public string GetUserAPIUrl { get; set; }

        /// <summary>
        /// 获取用户接口的参数
        /// </summary>
        public string GetUserApiParameter { get; set; }

        /// <summary>
        /// 校验模式 (如JWT)
        /// </summary>
        public string CheckType { get; set; }

        /// <summary>
        /// 校验接口方式 (GET/POST等)
        /// </summary>
        public string CheckAPIType { get; set; }

        /// <summary>
        /// 校验接口地址
        /// </summary>
        public string CheckAPIUrl { get; set; }

        /// <summary>
        /// 校验接口的参数
        /// </summary>
        public string CheckApiParameter { get; set; }

        /// <summary>
        /// 用户登录模式
        /// 0：登录扫码 1：登录 2：扫码，本地模式默认是0
        /// </summary>
        public int UserLoginMode { get; set; } = 0;

        /// <summary>
        /// 是否选择用户来源
        /// 如果没有选择则采用本地模式，默认true
        /// </summary>
        public bool IsSelect { get; set; } = true;

        /// <summary>
        /// 是否启用该用户来源配置
        /// </summary>
        public bool IsPassed { get; set; } = true;

    }
}
