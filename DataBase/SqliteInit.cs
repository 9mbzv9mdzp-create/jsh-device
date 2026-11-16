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
        /// 建表串行化锁：多个设备 VM 启动时会在各自线程 new DataAccess，CodeFirst 建表并发执行
        /// 会导致 SQLite 抛出 "database is locked"，这里串行化保证同一时刻只有一处建表    //2026-11-16
        /// </summary>
        private static readonly object InitLock = new object();    //2026-11-16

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

            lock (InitLock)
            {
                db.CodeFirst.InitTables(types);
            }
        }
    }
}
