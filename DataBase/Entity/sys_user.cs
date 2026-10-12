using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class sys_user
    {
        /// <summary>
        /// 用户ID
        /// </summary>
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        /// <summary>
        /// 用户卡号
        /// </summary>
        public string suCardNum { get; set; } 
        /// <summary>
        /// 角色
        /// </summary>
        public int suSRID { get; set; }
        /// <summary>
        /// 用户账号
        /// </summary>
        public string suAccountNum { get; set; }
        /// <summary>
        /// 用户姓名
        /// </summary>
        public string suName { get; set; }
        /// <summary>
        /// 用户密码
        /// </summary>
        public string suPwd { get; set; }
        /// <summary>
        /// 用户简介
        /// </summary>
        public string suBriefIntroduction { get; set; }
    }
    public class UserInfo : sys_user
    {
        public string srName { get; set; }
    }
}
