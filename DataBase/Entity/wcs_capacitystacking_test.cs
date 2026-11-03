using SqlSugar;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.Entity
{
    public class wcs_capacitystacking_test: CellDataModel
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        /// <summary>
        /// 托盘类型：（1：组盘1、2：组盘2）
        /// </summary>
        public int TrayType { get; set; }
        public string TrayCode { get; set; }

        public DateTime? TestTime { get; set; }
    }
    public class wcs_capacitystacking_h : wcs_stacking_h { }

    public class CellDataModel : INotifyPropertyChanged
    {
        public event PropertyChangedEventHandler PropertyChanged;
        
        protected void OnPropertyChanged([CallerMemberName] string propertyName = null)
        {
            PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
        }
        protected virtual bool SetProperty<T>(ref T member, T value, [CallerMemberName] string propertyName = null)
        {
            if (EqualityComparer<T>.Default.Equals(member, value))
            {
                return false;
            }

            member = value;
            OnPropertyChanged(propertyName);
            return true;
        }
        private int channelNo;
        public int ChannelNo { get { return channelNo; } set { SetProperty(ref channelNo , value); } }

        private string batteryCode;
        public string BatteryCode { get { return batteryCode; } set { SetProperty(ref batteryCode, value);  } }
        private string result;
        public string Result { get { return result; } set { SetProperty(ref result, value); } }

    }
}
