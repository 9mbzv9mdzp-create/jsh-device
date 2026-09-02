using ApiHandle;
using Confluent.Kafka;
using DataBase.DAL;
using DataBase.Entity;
using JSH.Device.Caches;
using JSH.Device.Configs.OCVConfig;
using JSH.Device.Controls;
using JSH.Device.Tools;
using JSH.Device.View.InternalView;
using JSH.Device.View;
using Microsoft.Xaml.Behaviors.Layout;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Threading;
using Utility;
using Wpf.Ui.Controls;

namespace JSH.Device.ViewModel
{
    internal class OcvViewModel : DeviceViewModel<OcvDataAccess, AutoOCVConfig, OcvCache>
    {
        public OcvViewModel()
        {
            if (InDesignMode)
            {
                CreateConfigInDesignMode();
            }
            Initialzation();
        }
        private float envTemperature;
        private int needleCount;
        private int switchboardCount;
        private bool pLCAuto;
        private bool isManual;
        private List<wcs_alarm_dic> Alarms;
        private int trayType = 1;
        private string testType = "电池测试";
        private string testMode = "本地测试";
        private string FmsDeviceType = "OCV1";
        private string MesInterFaceName = "";
        private bool needMaster;
        private string sTate;
        private ObservableCollection<wcs_autoocv_test> ocvdata;
        private ObservableCollection<wcs_autoocv_master> masterData;
        private ObservableCollection<wcs_autoocv_clear> clearData;
        /// <summary>
        /// 测试数据
        /// </summary>
        public ObservableCollection<wcs_autoocv_test> OCVData { get => ocvdata; set => SetProperty(ref ocvdata, value); }
        /// <summary>
        /// 校准数据
        /// </summary>
        public ObservableCollection<wcs_autoocv_master> MasterData { get => masterData; set => SetProperty(ref masterData, value); }
        /// <summary>
        /// 清零数据
        /// </summary>
        public ObservableCollection<wcs_autoocv_clear> ClearData { get => clearData; set => SetProperty(ref clearData, value); }
        /// <summary>
        /// 测试模式 (联机，本地)
        /// </summary>
        public string TestMode { get => testMode; set => SetProperty(ref testMode, value); }
        /// <summary>
        /// 测试类型(电池测试，校准测试，清零测试)
        /// </summary>
        public string TestType { get => testType; set => SetProperty(ref testType, value); }
        /// <summary>
        /// 需要校准
        /// </summary>
        public bool NeedMaster { get => needMaster; set => SetProperty(ref needMaster, value); } 
        /// <summary>
        /// 环境温度
        /// </summary>
        public float EnvTemperature { get => envTemperature; set => SetProperty(ref envTemperature, value); }
        /// <summary>
        /// 探针使用次数
        /// </summary>
        public int NeedleCount { get => needleCount; set => SetProperty(ref needleCount, value); }
        /// <summary>
        /// 切换板使用次数
        /// </summary>
        public int SwitchboardCount { get => switchboardCount; set => SetProperty(ref switchboardCount, value); }


        protected override void Run()
        {
            throw new NotImplementedException();
        }

        protected override bool SelfCheck()
        {
            throw new NotImplementedException();
        }

        protected override bool Stop()
        {
            throw new NotImplementedException();
        }
        private void Initialzation()
        {
            PCtoPLC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 7,Title = "上位机启动", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 1,Title = "扫码完成", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =1 },
                new SignalItem {Id = 2,Title = "允许出盘", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 3,Title = "测温完成", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
                new SignalItem {Id = 5,Title = "测试完成", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0,SignalType =1 },
            };
            PLCtoPC = new ObservableCollection<SignalItem>()
            {
                new SignalItem {Id = 5,  Title = "自动", Symbol = SymbolRegular.Connected16, Status = 0 ,SignalType =2},
                new SignalItem {Id = 7,  Title = "心跳", Symbol = SymbolRegular.CheckmarkCircle16, Status = 0,SignalType =2 },
                new SignalItem {Id = 12,  Title = "报警", Symbol = SymbolRegular.Warning12, Status = 0,SignalType =2 },
                new SignalItem {Id = 6, Title = "初始化完成", Symbol = SymbolRegular.ArrowStepOver16, Status = 0,SignalType =2 },
                new SignalItem {Id =4, Title = "测试触发", Symbol = SymbolRegular.SoundWaveCircle24, Status = 0 ,SignalType =2},
                new SignalItem {Id =1, Title = "扫码请求", Symbol = SymbolRegular.BarcodeScanner24, Status = 0,SignalType =2 },
                new SignalItem {Id =10, Title = "请求校准", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
                new SignalItem {Id =9, Title = "请求清零", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
                new SignalItem {Id =2, Title = "请求测温", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
                new SignalItem {Id = 3, Title="请求出盘",Symbol=SymbolRegular.CheckmarkCircle16,Status = 0,SignalType=2},
                new SignalItem {Id =11, Title = "有无料", Symbol = SymbolRegular.Check24, Status = 0 ,SignalType =2},
            };
            SystemToPC = new ObservableCollection<SignalItem>()
            {
                 new SignalItem { Id =1, Title = "MES", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =2, Title = "内阻表", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =4, Title = "正极壳压", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =5, Title = "负极壳压", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =6, Title = "PLC", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =8, Title = "电池温度仪", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
                 new SignalItem { Id =9, Title = "切换板", Symbol = SymbolRegular.CheckmarkCircle24, Status = 0 ,SignalType =2},
            };
       
            if (InDesignMode) return;
       
            Alarms = GlobalPara.BaseDA.GetAlarms(ConfigData.DeviceId);
            GlobalPara.BaseDA.AlarmEndFromStart();
            LogName = "OCV日志";



        }
    }
}
