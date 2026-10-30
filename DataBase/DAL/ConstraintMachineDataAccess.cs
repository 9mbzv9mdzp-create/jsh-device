using Communication.Configs;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.DAL
{
    public class ConstraintMachineDataAccess: BaseDataAccess
    {
        public ConstraintMachineDataAccess() : base((DBConfig)null)
        {
            throw new NotSupportedException("不支持无参构造调用");
        }
        public ConstraintMachineDataAccess(DBConfig config) : base(config)
        {
        }
        /// <summary>
        /// SQLite 专属配置构造
        /// </summary>
        public ConstraintMachineDataAccess(SqliteConfig config) : base(config)
        {
        }

        /// <summary>
        /// 添加单条拘束机出盘测试数据
        /// </summary>
        public bool AddConstraintTest(wcs_constraint_test data)
        {
            return Db.Insertable<wcs_constraint_test>(data).ExecuteCommand() > 0;
        }
    }
}
