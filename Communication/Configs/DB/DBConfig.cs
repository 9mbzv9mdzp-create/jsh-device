
using System;
using System.ComponentModel;

namespace Communication.Configs
{
    public class DBConfig : ConfigBase
    {
          
        [LCategory("数据库|数据库配置")]
        [LDisplayName("数据库类型")]
        /// <summary>
        /// 数据库类型
        /// </summary> 
        public DBType DbType { get; set; }
        /// <summary>
        /// 数据库的ip
        /// </summary> 
        [LCategory("数据库|数据库配置")]
        [LDisplayName("IP地址")]
        public string DbIp { get; set; } = "192.168.22.22";
        /// <summary>
        /// 数据库实例名
        /// </summary> 
        [LCategory("数据库|数据库配置")]
        [LDisplayName("实例名")]
        public string DbName { get; set; } = "capanew";
        /// <summary>
        /// 数据库端口
        /// </summary> 
        [LCategory("数据库|数据库配置")]
        [LDisplayName("端口")]
        public int DbPort { get; set; } = 3306;
        /// <summary>
        /// 数据库登入名
        /// </summary> 
        [LCategory("数据库|数据库配置")]
        [LDisplayName("用户名")]

        public string DbUserName { get; set; } = "root";
        /// <summary>
        /// 数据库登入密码
        /// </summary> 
        [LCategory("数据库|数据库配置")]
        [LDisplayName("密码")]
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
        /// <summary>
        /// 根据配置获取数据库连接字符串
        /// </summary>
        /// <param name="tag"></param>
        /// <returns></returns>
        /// <exception cref="Exception"></exception>
        public static string GetConnStr(this DBConfig tag)
        {
            if (tag == null) return null;
            switch (tag.DbType)
            {
                case DBType.Oracle:
                    return string.Format("Data Source=(LDescription=(ADDRESS=(PROTOCOL=TCP)(HOST={0})(PORT={1}))(CONNECT_DATA=(SERVICE_NAME={2})));User Id={3};Password={4}", tag.DbIp, tag.DbPort, tag.DbName, tag.DbUserName, tag.DbPassWord);
                case DBType.SqlServer:
                    return string.Format("server={0}; uid={1}; pwd={2};database={3}", tag.DbIp, tag.DbUserName, tag.DbPassWord, tag.DbName);
                case DBType.MySql:
                    return $"Server={tag.DbIp};Port={tag.DbPort};Database={tag.DbName};Uid={tag.DbUserName};Pwd={tag.DbPassWord};Pooling=true;Min Pool Size=10;Max Pool Size=1500;Connection Timeout=5;SSLMode=None;";
                case DBType.Sqllite:
                    var file = tag.DbName;
                    if (string.IsNullOrWhiteSpace(file)) file = "jsh_device.db";
                    if (!file.EndsWith(".db", StringComparison.OrdinalIgnoreCase)) file += ".db";
                    if (!System.IO.Path.IsPathRooted(file))
                        file = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, file);
                    // BusyTimeout：多个连接同时读写 SQLite 时排队等待（毫秒），避免直接抛 "database is locked"    //2026-11-16
                    return $"Data Source={file};Version=3;BusyTimeout=30000;";    //2026-11-16
            }
            throw new Exception($"错误的数据库类型{tag.DbType}");
        }

    }
}
