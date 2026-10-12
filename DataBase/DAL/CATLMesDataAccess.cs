using Communication.Configs;
using DataBase.Core;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.DAL
{
    public class CATLMesDataAccess : GetDBBase
    {
        public CATLMesDataAccess(DBConfig config) : base(config)
        {
        }
        /// <summary>
        /// SQLite 专属配置构造
        /// </summary>
        public CATLMesDataAccess(SqliteConfig config) : base(config)
        {
        }

        /// <summary>
        /// 获取mesconfig整表数据
        /// </summary>
        /// <returns></returns>
        public List<sys_mes_config_table> GetMesConfigDataList()
        {
            return Db.Queryable<sys_mes_config_table>().ToList();  
        }
    }
}
