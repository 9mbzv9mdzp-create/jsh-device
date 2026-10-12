using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_ocv_meter
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }

        public string MeterType { get; set; }

        public string Description { get; set; }

        public string SignalName { get; set; }

        public string SingalWriteCommand { get; set; }
        public string SingalReadCommand { get; set; }


    }

}
