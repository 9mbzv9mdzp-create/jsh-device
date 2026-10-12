using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_device_production_log
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; } 
        public int DeviceID { get; set; }
        public DateTime OperationTime { get; set; }
        public string OperationType { get; set; }
        public int Count { get; set; }
        public int Result { get; set; }
    }
}
