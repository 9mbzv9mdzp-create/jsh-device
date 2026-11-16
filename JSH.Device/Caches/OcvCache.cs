using Confluent.Kafka;
using DataBase.Entity;
using DocumentFormat.OpenXml.Drawing.Charts;
using JSH.Device.View.InternalView;
using JSH.Device.ViewModel;
using Microsoft.Xaml.Behaviors.Layout;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using static System.Runtime.CompilerServices.RuntimeHelpers;

namespace JSH.Device.Caches
{
    public class OcvCache:CacheBase
    {
        #region 属性
        private float envTemperature;
        /// <summary>
        /// 环境温度
        /// </summary>
        [DisplayName("环境温度")]
        public float EnvTemperature { get => envTemperature; set => SetProperty(ref envTemperature, value); }
        private int needleCount;
        /// <summary>
        /// 探针使用次数
        /// </summary>
        [DisplayName("探针使用次数")]
        public int NeedleCount { get => needleCount; set => SetProperty(ref needleCount, value); }
        private int switchboardCount;
        /// <summary>
        /// 切换板使用次数
        /// </summary>
        [DisplayName("切换板使用次数")]
        public int SwitchboardCount { get => switchboardCount; set => SetProperty(ref switchboardCount, value); }
        string trayCode;
        /// <summary>
        /// 托盘条码
        /// </summary>
        [DisplayName("托盘条码")]
        public string TrayCode
        {
            get => trayCode;
            set => SetProperty(ref trayCode, value);
        }

        ///// <summary>
        ///// 手动通道
        ///// </summary>
        //private int handlechannel;

        //public int Handlechannel
        //{
        //    get => handlechannel;
        //    set => SetProperty(ref handlechannel, value);
        //}
        /// <summary>
        /// 电芯条码
        /// </summary>
        private ObservableCollection<wcs_autoocv_test> ocvdata;
        private ObservableCollection<wcs_autoocv_master> masterData;
        private ObservableCollection<wcs_autoocv_clear> clearData;
        /// <summary>
        /// 测试数据
        /// </summary>
        [DisplayName("测试数据")]
        public ObservableCollection<wcs_autoocv_test> OCVData { get => ocvdata; set => SetProperty(ref ocvdata, value); }
        /// <summary>
        /// 校准数据
        /// </summary>
        [DisplayName("校准数据")]
        public ObservableCollection<wcs_autoocv_master> MasterData { get => masterData; set => SetProperty(ref masterData, value); }
        /// <summary>
        /// 清零数据
        /// </summary>
        [DisplayName("清零数据")]
        public ObservableCollection<wcs_autoocv_clear> ClearData { get => clearData; set => SetProperty(ref clearData, value); }
        private int trayType = 1;
        /// <summary>
        /// 测试类型 1:电池测试 2:校准测试 3:清零测试
        /// </summary>
        [DisplayName("测试类型")]
        public int TrayType
        {
            get => trayType; set
            {
                SetProperty(ref trayType, value);
                if (value == 1)
                    TestType = "电池测试";
                else if (value == 2)
                    TestType = "校准测试";
                else if (value == 3)
                    TestType = "清零测试";
            }
        }
        private string testType = "电池测试";
        private string testMode = "本地测试";

        private bool needMaster;
        /// <summary>
        /// 测试模式 (联机，本地)
        /// </summary>
        [DisplayName("测试模式")]
        public string TestMode { get => testMode; set => SetProperty(ref testMode, value); }
        /// <summary>
        /// 测试类型(电池测试，校准测试，清零测试)
        /// </summary>
        [DisplayName("测试类型")]
        public string TestType { get => testType; set => SetProperty(ref testType, value); }
        /// <summary>
        /// 需要校准
        /// </summary>
        [DisplayName("是否需要校准")]
        public bool NeedMaster { get => needMaster; set => SetProperty(ref needMaster, value); }
        [Category("参数设置|校准参数")]
        [DisplayName("上次校准时间")]
        [PropertyTools.DataAnnotations.ReadOnly(true)]
        public DateTime LastMasterTime { get; set; } = DateTime.Parse("2014-12-12 08:12:44");
        public bool NeedClear = false;
        /// <summary>
        /// PLC探针使用次数
        /// </summary>
        [DisplayName("PLC探针使用次数")]
        public int PLCNeedleCount { get; set; }
        #region PLC信号




        /// <summary>
        /// 从调度FMS获取工序
        /// </summary>
        [DisplayName("从调度FMS获取工序")]
        public string FmsProcessCode { get; set; }

        

        public class ocvcheckConfig
        {
            public string SwitchboardOneCOM { get; set; }
            public string SwitchboardTwoCOM { get; set; }
            public string CellTemperatureCOM { get; set; }
            public string VoltaPMeterConfig { get; set; }
            public string VoltaNMeterConfig { get; set; }
            public string ResistanceMeterConfig { get; set; }
        }
        #endregion

        #endregion
        [Category("参数设置|NG参数")]
        [DisplayName("下次 当前通道已累计NG次数每日清零时间")]
        public DateTime NextNowChannelNgLjCountDateTime { get; set; } = DateTime.Parse("2014-12-12 08:12:44");
        [Category("参数设置|校准参数")]
        [DisplayName("记录校准时间1")]
        public string MasterTimeInsertTime1 { get; set; }//记录校准时间1 
        [Category("参数设置|校准参数")]
        [DisplayName("记录校准时间2")]
        public string MasterTimeInsertTime2 { get; set; }//记录校准时间2
        bool isManual;
        /// <summary>
        /// 是否PLC手动
        /// </summary>
        [DisplayName("是否PLC手动")]
        public bool IsManual { get => isManual; set => SetProperty(ref isManual, value); }
        /// <summary>
        /// 通道累计NG次数
        /// </summary>
         
        public int[] ChannelNGCount = new int[400];

        //电池参数
        
        public CellFloat cellFloat;
        int handlechannel;
        /// <summary>
        /// 手动读取的通道
        /// </summary>
        [DisplayName("手动读取的通道")]
        public int Handlechannel { get => handlechannel; set => SetProperty(ref handlechannel, value); }
    }
}
