using System;

namespace Communication.Configs
{
    /// <summary>
    /// SQLite 本地数据库专属连接配置。
    /// SQLite 为单机文件库，不需要 IP/端口/账号密码，仅需数据库文件路径；
    /// 首次启动连接时自动创建 .db 文件并按实体自动建表。
    /// </summary>
    public class SqliteConfig : ConfigBase
    {
        [LDisplayName("数据库文件路径")]
        [LDescription("SQLite 数据库文件（.db）。相对路径基于程序运行目录，首次启动自动创建")]
        public string DbFilePath { get; set; } = "jsh_device.db";

        /// <summary>
        /// 生成 System.Data.SQLite 连接串（绝对路径 + Version=3）
        /// </summary>
        public string GetConnStr()
        {
            var file = DbFilePath;
            if (string.IsNullOrWhiteSpace(file)) file = "jsh_device.db";
            if (!file.EndsWith(".db", StringComparison.OrdinalIgnoreCase)) file += ".db";
            if (!System.IO.Path.IsPathRooted(file))
            {
                file = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, file);
            }
            // BusyTimeout：多个连接同时读写 SQLite 时排队等待（毫秒），避免直接抛 "database is locked"    //2026-11-16
            return $"Data Source={file};Version=3;BusyTimeout=30000;";    //2026-11-16
        }

        /// <summary>
        /// 转为通用 DBConfig（供数据库访问层使用）
        /// </summary>
        public DBConfig ToDBConfig() => new DBConfig()
        {
            DbType = DBType.Sqllite,
            DbName = DbFilePath,
        };
    }
}
