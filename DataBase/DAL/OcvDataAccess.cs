using Communication.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.DAL
{
    public class OcvDataAccess : BaseDataAccess
    {
        public OcvDataAccess() : base(null)
        {
            throw new NotSupportedException("不支持无参构造调用");
        }
        public OcvDataAccess(DBConfig config) : base(config)
        {
        }
    }
}
