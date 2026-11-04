using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_autoocv_test
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public string TrayCode { get; set; }
        public string BatteryCode { get; set; }
        public int ChannelNo { get; set; }
        public float Voltage { get; set; }
        public float PositivePoleV { get; set; }
        public float NegativePoleV { get; set; }
        public float Resistance { get; set; }
        public float EnvTemperature { get; set; }
        public float CellTemperature { get; set; }
        public DateTime TestTime { get; set; }
        public string Result { get; set; }

        public string Operation { get; set; }
        /// <summary>
        /// ocv1的数据(求K值的)
        /// </summary>
        public float Ocv1Value { get; set; }
        /// <summary>
        /// ocv1的时间(求K值的)
        /// </summary>
        public DateTime? OcvTime { get; set; }
    }
    public class wcs_autoocv_test_h : wcs_autoocv_test
    {
        public string Operation { get; set; } 
    }
}
