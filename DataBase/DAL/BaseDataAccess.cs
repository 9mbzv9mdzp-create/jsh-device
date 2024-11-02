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
    public class BaseDataAccess : GetDBBase 
    {
        public BaseDataAccess(DBConfig config) : base(config)
        {

        }

        public List<wcsDeviceConfigDetail> GetDeviceConfigDetails()
        {
            return Db.Queryable<wcsDeviceConfigDetail>().ToList();
        }
    }
}
