using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_inflator_test
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public int Floor { get; set; }
        public int TestType { get; set; }
        public string  TrayCode { get; set; }
        public int ChannelNo { get; set; }  
        public string BatteryCode { get; set; }
       
        public int TestStress{ get; set; }
        public DateTime? TestTime { get; set; }


        public string Step1 { get; set; }
        public DateTime? startTime1 { get; set; }
        public string canonyali1 { get; set; }
        public string qyalizhi1 { get; set; }
        [DisplayName("压力值1")] 
        public string yalizhi1 { get; set; }
        public string duration1 { get; set; }
        public string xieloulv1 { get; set; }

        public string Step2 { get; set; }
        public DateTime? startTime2 { get; set; }
        public string canonyali2 { get; set; }
        public string qyalizhi2 { get; set; }
        [DisplayName("压力值2")]

        public string yalizhi2 { get; set; }
        public string duration2 { get; set; }
        public string xieloulv2 { get; set; }

        public string Step3 { get; set; }
        public DateTime? startTime3 { get; set; }
        public string canonyali3 { get; set; }
        public string qyalizhi3 { get; set; }
        [DisplayName("压力值3")]
        public string yalizhi3 { get; set; }
        public string byyl { get; set; }
     
        public string duration3 { get; set; }
        public string xieloulv3 { get; set; }
        public string NGMessage { get; set; }

        public string Operation { get; set; }
        public int Column { get; set; }

    }
}
