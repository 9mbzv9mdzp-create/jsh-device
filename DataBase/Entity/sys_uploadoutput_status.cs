using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class sys_uploadoutput_status
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; } 
        public string StartTime { get; set; }
        public string EndTime { get; set; }
        public string UploadTime { get; set; }
        /// <summary>
        /// 0 未上传，1已上传
        /// </summary>
        public int UploadStatus { get; set; }
    }
}
