
using System;
using System.ComponentModel;

namespace Communication.Configs
{
    public class DBConfig : ConfigBase
    {



        /// <summary>
        /// 数据库类型
        /// </summary>
        [Category("数据库|数据库配置")]
        [DisplayName("数据库类型")]
        public DBType DbType { get; set; }
        /// <summary>
        /// 数据库的ip
        /// </summary> 
        [Category("数据库|数据库配置")]
        [DisplayName("IP地址")]
        public string DbIp { get; set; } = "192.168.22.22";
        /// <summary>
        /// 数据库实例名
        /// </summary> 
        [Category("数据库|数据库配置")]
        [DisplayName("实例名")]
        public string DbName { get; set; } = "capanew";
        /// <summary>
        /// 数据库端口
        /// </summary> 
        [Category("数据库|数据库配置")]
        [DisplayName("端口")]
        public int DbPort { get; set; } = 3306;
        /// <summary>
        /// 数据库登入名
        /// </summary> 
        [Category("数据库|数据库配置")]
        [DisplayName("用户名")]
        public string DbUserName { get; set; } = "root";
        /// <summary>
        /// 数据库登入密码
        /// </summary> 
        [Category("数据库|数据库配置")]
        [DisplayName("密码")]
        [PasswordPropertyText]
        public string DbPassWord { get; set; } = "root";

    }
    /// <summary>
    /// 数据库类型
    /// </summary>
    public enum DBType
    {
        MySql,
        Oracle,
        SqlServer,
        Sqllite
    }
    public static class ConnStrHelper
    {
        public static string GetConnStr(this DBConfig tag)
        {
            if (tag == null) return null;
            switch (tag.DbType)
            {
                case DBType.Oracle:
                    return string.Format("Data Source=(DESCRIPTION=(ADDRESS=(PROTOCOL=TCP)(HOST={0})(PORT={1}))(CONNECT_DATA=(SERVICE_NAME={2})));User Id={3};Password={4}", tag.DbIp, tag.DbPort, tag.DbName, tag.DbUserName, tag.DbPassWord);
                case DBType.SqlServer:
                    return string.Format("server={0}; uid={1}; pwd={2};database={3}", tag.DbIp, tag.DbUserName, tag.DbPassWord, tag.DbName);
                case DBType.MySql:
                    return $"Server={tag.DbIp};Database={tag.DbName};Uid={tag.DbUserName};Pwd={tag.DbPassWord};port={tag.DbPort}; ";
            }
            throw new Exception($"错误的数据库类型{tag.DbType}");
        }

    }
}
