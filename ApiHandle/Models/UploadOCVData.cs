using System;
using System.Collections.Generic;
using System.EnterpriseServices;
using System.Linq;
using System.Security.Policy;
using System.Text;
using System.Threading.Tasks;
using static System.Runtime.CompilerServices.RuntimeHelpers;
using System.Web.Services.Description;
using System.ComponentModel;

namespace ApiHandle.Models
{
    public class UploadOCVData
    {
        private string site;
        private string operation;
        private string tray_code;
        private string operationRevision;
        private string resource;
        private string activityID;
        private string user;
        private string pwd;
        private List<CollectData> datas;

       public  MessPara Para { get; set; }
        public List<CollectData> Datas { get => datas; set => datas = value; }
    }
    public class MessPara
    {
        private string site;
        private string operation;
        private string tray_code;
        private string operationRevision;
        private string resource;
        private string activityID;
        private string user;
        private string pwd;
        public string Site { get => site; set => site = value; }
        public string Operation { get => operation; set => operation = value; }
        public string Tray_code { get => tray_code; set => tray_code = value; }
        public string OperationRevision { get => operationRevision; set => operationRevision = value; }
        public string Resource { get => resource; set => resource = value; }
        public string ActivityID { get => activityID; set => activityID = value; } 
        public string User { get => user; set => user = value; } 
        public string Pwd { get => pwd; set => pwd = value; }
    }
    public class CollectData
    {
        public string CellCode { get; set; }

        public CellData Data { get; set; }
    }

    public class CellData
    {
        /// <summary>
        /// 通道号
        /// </summary>
        public int Channel { get; set; }
        /// <summary>
        /// 内阻
        /// </summary>
        public float Resistance { get; set; }
        /// <summary>
        /// 温度
        /// </summary>
        public float CellTemperature { get; set; }

        /// <summary>
        /// 电压
        /// </summary>
        public float Voltage { get; set; }
        /// <summary>
        /// 测量正极壳电压，正极柱的电压(读取电压表) 
        /// </summary>
        public float PositivePoleV { get; set; }
        /// <summary>
        /// 测量负极壳电压，负极柱的电压(读取电压表) 
        /// </summary>
        public float NegativePoleV { get; set; }

        public string TestTime { get; set; }
    }
}
