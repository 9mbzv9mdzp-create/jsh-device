using Communication;
using Communication.Configs;
using SqlSugar;
using System;
using System.Data.SQLite;
using System.IO;

namespace DataBase.Core
{
    /// <summary>
    /// SQLite 数据库文件自动创建事件参数
    /// </summary>
    public class SqliteDbCreatedEventArgs : EventArgs
    {
        /// <summary>自动创建的数据库文件绝对路径</summary>
        public string FilePath { get; }

        public SqliteDbCreatedEventArgs(string filePath)
        {
            FilePath = filePath;
        }
    }

    public abstract class GetDBBase
    {
        /// <summary>
        /// SQLite 数据库文件不存在被自动创建（含建表）后触发
        /// <para>UI 层订阅后弹窗提示即可；回调线程不固定，弹窗请自行切到 UI 线程</para>
        /// </summary>
        public static event EventHandler<SqliteDbCreatedEventArgs> SqliteDbCreated;

        private SqlSugarClient db;
        /// <summary>
        /// 当前数据库配置（SQLite 模式用于定位 db 文件等）
        /// </summary>
        protected DBConfig Config { get; private set; }

        public GetDBBase(DBConfig config)
        {
            Config = config;
            db = new SqlSugarClient(BuildConfig(config));
            if (config.DbType == DBType.Sqllite)
            {
                var created = EnsureSqliteDbFile(config);
                SqliteInit.EnsureTables(db);
                if (created) OnSqliteDbCreated(config);
            }
        }

        /// <summary>
        /// 构建 SqlSugar 连接配置
        /// <para>EntityService：string 列默认可空——CodeFirst 默认 string 生成 NOT NULL，
        /// 现有 DAL 插入时大量 string 字段不赋值（null），必须放开为空</para>
        /// </summary>
        private static ConnectionConfig BuildConfig(DBConfig config)
        {
            return new ConnectionConfig()
            {
                DbType = SetDBType(config.DbType.ToString()),
                ConnectionString = config.GetConnStr(),
                IsAutoCloseConnection = true,
                ConfigureExternalServices = new ConfigureExternalServices()
                {
                    EntityService = (property, column) =>
                    {
                        // string 与可空值类型（DateTime?/int?/float? 等）默认可空：
                        // CodeFirst 默认 string 生成 NOT NULL，且 SqlSugar 5.1.4 对 Nullable<DateTime>
                        // 存在误判（DateTime? 被生成 NOT NULL），而现有 DAL 插入时大量此类字段不赋值（null）
                        var t = property.PropertyType;
                        if (t == typeof(string) || Nullable.GetUnderlyingType(t) != null)
                        {
                            column.IsNullable = true;
                        }
                    }
                }
            };
        }

        /// <summary>
        /// SQLite 专属配置构造
        /// </summary>
        public GetDBBase(SqliteConfig config) : this(config?.ToDBConfig())
        {
        }

        protected SqlSugarClient Db { get => db.CopyNew(); private set => db = value; }

        private static DbType SetDBType(string dbType)
        {
            if (dbType == null)
            {
                return DbType.MySql;
            }
            switch (dbType.ToLower())
            {
                case "sqlserver":
                    return DbType.SqlServer;
                case "mysql":
                    return DbType.MySql;
                case "oracle":
                    return DbType.Oracle;
                case "sqlite":
                case "sqllite": // 兼容 DBType 枚举成员 "Sqllite" 的历史拼写
                    return DbType.Sqlite;
                default:
                    return DbType.MySql;
            }
        }

        public void SetConnStr(string connStr) => Db.Ado.Connection.ConnectionString = connStr;
        /// <summary>
        /// SQLite 专属配置重设连接
        /// </summary>
        public void SetConnStr(SqliteConfig config) => SetConnStr(config?.ToDBConfig());
        public void SetConnStr(DBConfig config)
        {
            Config = config;
            db = new SqlSugarClient(BuildConfig(config));
            if (config.DbType == DBType.Sqllite)
            {
                var created = EnsureSqliteDbFile(config);
                SqliteInit.EnsureTables(db);
                if (created) OnSqliteDbCreated(config);
            }
        }

        /// <summary>
        /// 检测 SQLite 库文件：不存在则自动创建（含父目录），返回是否新建
        /// </summary>
        private static bool EnsureSqliteDbFile(DBConfig config)
        {
            var path = config?.DbName;
            if (string.IsNullOrWhiteSpace(path)) return false;
            if (!Path.IsPathRooted(path))
            {
                path = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, path);
            }

            if (File.Exists(path)) return false;

            var dir = Path.GetDirectoryName(path);
            if (!string.IsNullOrEmpty(dir) && !Directory.Exists(dir))
            {
                Directory.CreateDirectory(dir);
            }

            // 通过 SQLite 连接生成有效的空库文件（0 字节文件也可用，但连接打开会写入完整文件头）
            using (var conn = new SQLiteConnection($"Data Source={path};Version=3;"))
            {
                conn.Open();
            }
            return true;
        }

        private static void OnSqliteDbCreated(DBConfig config)
        {
            var path = config?.DbName;
            if (string.IsNullOrWhiteSpace(path)) return;
            if (!Path.IsPathRooted(path))
            {
                path = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, path);
            }
            SqliteDbCreated?.Invoke(null, new SqliteDbCreatedEventArgs(path));
        }
        /// <summary>
        /// 检查数据库的连接
        /// </summary>
        /// <returns></returns>
        public Result TestConnected()
        {
            var result = new Result()
            {
                IsSuccess = true,
                Message = $"[{this}]数据库连接成功！"
            };

            if (Db == null)
            {
                result.IsSuccess = false;
                result.ErrorCode = ErrorCode.SYSTEM_ERROR;
                result.Message = $"[{this}]数据库连接失败，DB对象为空！";
                return result;
            }

            try
            {
                using (var Db2 = Db)
                {
                    Db2.Ado.Connection.ConnectionString = Db2.CurrentConnectionConfig.ConnectionString;

                    if (Db2.Ado.Connection.State == System.Data.ConnectionState.Closed)
                    {
                        Db2.Ado.Connection.Open();
                    }

                    if (Db2.Ado.Connection.State == System.Data.ConnectionState.Open)
                    {
                        return result;
                    }
                    else
                    {
                        result.IsSuccess = false;
                        result.Message = $"[{this}]数据库连接失败！";
                        return result;
                    }
                }
            }
            catch (Exception ex)
            { 
                result.IsSuccess = false;
                result.ErrorCode = ErrorCode.SYSTEM_ERROR;
                result.Message = $"[{this}]数据库连接失败: {ex.Message}";
                return result;
            }
        }
 
    }

}
