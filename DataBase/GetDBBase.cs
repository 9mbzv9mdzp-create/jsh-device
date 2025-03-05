using Communication;
using Communication.Configs;
using SqlSugar;
using System;
using static Org.BouncyCastle.Math.EC.ECCurve;

namespace DataBase.Core
{
    public abstract class GetDBBase
    {
        private SqlSugarClient db;

        public GetDBBase(DBConfig config)
        {
            db = new SqlSugarClient(new ConnectionConfig()
            {
                DbType = SetDBType(config.DbType.ToString()),
                ConnectionString = config.GetConnStr(),
                IsAutoCloseConnection = true
            });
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
                    return DbType.Sqlite;
                default:
                    return DbType.MySql;
            }
        }

        public void SetConnStr(string connStr) => Db.Ado.Connection.ConnectionString = connStr;
        public void SetConnStr(DBConfig config) => db = new SqlSugarClient(new ConnectionConfig()
        {
            DbType = SetDBType(config.DbType.ToString()),
            ConnectionString = config.GetConnStr(),
            IsAutoCloseConnection = true
        });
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
