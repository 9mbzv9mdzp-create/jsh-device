using DataBase.Entity;
using SqlSugar;
using System;
using System.Linq;

namespace DataBase.Core
{
    /// <summary>
    /// SQLite 数据库初始化（CodeFirst 原则）：
    /// <para>实体类即表结构——启动时自动扫描 DataBase.Entity 下的全部实体类建表，缺表创建、已存在不重复建。</para>
    /// <para>新增/修改实体后无需维护建表 SQL，重启即自动同步表结构。</para>
    /// <para>UserInfo 为查询投影 DTO（非表），已排除。</para>
    /// </summary>
    public static class SqliteInit
    {
        /// <summary>
        /// 按实体 CodeFirst 建表（幂等）
        /// </summary>
        public static void EnsureTables(SqlSugarClient db)
        {
            if (db == null) return;

            var types = typeof(SqliteInit).Assembly.GetTypes()
                .Where(t => t.Namespace == "DataBase.Entity"
                         && t.IsClass
                         && !t.IsAbstract
                         && t != typeof(UserInfo))
                .ToArray();

            db.CodeFirst.InitTables(types);
        }
    }
}
