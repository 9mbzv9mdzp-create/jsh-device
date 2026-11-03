using DataBase.Entity;
using JSH.Device.ViewModel;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Caches
{
    public class SortingMachineCache : CacheBase
    {

  

        ObservableCollection<wcs_capacitystacking_test> clawBatteryCodes = new ObservableCollection<wcs_capacitystacking_test>();
        /// <summary>
        /// 机械爪数据
        /// </summary>
        public ObservableCollection<wcs_capacitystacking_test> ClawBatteryCodes
        {
            get { return clawBatteryCodes; }
            set
            {
                SetProperty(ref clawBatteryCodes, value);
            }
        }


        private string trayBatteryCode3;
        private string trayBatteryCode2;
        private string trayBatteryCode1;
        [Category("基础设置|托盘条码")]
        [DisplayName("组盘条码3")]
        [Browsable(false)]
        public string TrayBatteryCode3 { get => trayBatteryCode3?.Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "").Trim(); set => SetProperty(ref trayBatteryCode3, value); }

        [Category("基础设置|托盘条码")]
        [DisplayName("组盘条码2")]
        [Browsable(false)]
        public string TrayBatteryCode2 { get => trayBatteryCode2?.Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "").Trim(); set => SetProperty(ref trayBatteryCode2, value); }
        [Category("基础设置|托盘条码")]
        [DisplayName("组盘条码1")]
        [Browsable(false)]
        public string TrayBatteryCode1 { get => trayBatteryCode1?.Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "").Trim(); set => SetProperty(ref trayBatteryCode1, value); }



        /// <summary>
        /// 拆组盘完成流程步
        /// </summary>
        public int[] EndTrayStep = new int[3];
        ObservableCollection<wcs_capacitystacking_test> tray3BatteryCodes =new ObservableCollection<wcs_capacitystacking_test>();
        /// <summary>
        /// 组盘3电芯条码
        /// </summary>
        public ObservableCollection<wcs_capacitystacking_test> Tray3BatteryCodes
        {
            get { return tray3BatteryCodes; }
            set
            {
                SetProperty(ref tray3BatteryCodes, value);
            }
        }
        ObservableCollection<wcs_capacitystacking_test> tray2BatteryCodes = new ObservableCollection<wcs_capacitystacking_test>();
        /// <summary>
        /// 组盘2电芯条码(NG盘)
        /// </summary>
        public ObservableCollection<wcs_capacitystacking_test> Tray2BatteryCodes
        {
            get { return tray2BatteryCodes; }
            set
            {
                SetProperty(ref tray2BatteryCodes, value);
            }
        }
        ObservableCollection<wcs_capacitystacking_test> tray1BatteryCodes = new ObservableCollection<wcs_capacitystacking_test>();
        /// <summary>
        /// 组盘1电芯条码(拆盘)
        /// </summary>
        public ObservableCollection<wcs_capacitystacking_test> Tray1BatteryCodes
        {
            get { return tray1BatteryCodes; }
            set
            {
                SetProperty(ref tray1BatteryCodes, value);
            }
        }
 
    }
}
