using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class sys_role
    {
        /// <summary>
        /// 角色ID
        /// </summary>
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        /// <summary>
        /// 角色名称
        /// </summary>
        public string srName { get; set; }
        /// <summary>
        /// 角色权限
        /// </summary>
        public string srJurisdiction { get; set; }
        /// <summary>
        /// 角色权限细节
        /// </summary>
        public string srRoleDetail { get; set; }
        /// <summary>
        /// 角色简介
        /// </summary>
        public string srBriefIntroduction { get; set; }
    }
}
