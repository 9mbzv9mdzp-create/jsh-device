using SqlSugar;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Media;

namespace DataBase.Entity
{
    public class wcs_fullscan_data: INotifyPropertyChanged
    {
        private string fullsacnBtCode;
        private int result;
        private string resultStr = "校验中";
        private SolidColorBrush resultColor = Brushes.White;

        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]

        public int Id { get; set; }
        /// <summary>
        /// 托盘条码
        /// </summary>
        public string TrayCode { get; set; }
        /// <summary>
        /// 通道号
        /// </summary>
        public int ChannelNo { get; set; }
        /// <summary>
        /// mes获取的电芯条码
        /// </summary>
        public string BatteryCode { get; set; }
        /// <summary>
        /// 面扫获取的电芯条码
        /// </summary>
        public string FullsacnBtCode
        {
            get => fullsacnBtCode; set
            {
                fullsacnBtCode = value;
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(nameof(FullsacnBtCode)));
            }
        }
        public DateTime UpdateTime { get; set; }
        /// <summary>
        /// 比较结果
        /// 0 校验中, 1 ok , 2 校验失败，3 无条码 , 4 扫码NG
        /// </summary>
        public int Result
        {
            get => result; set
            {
                result = value;
                ResultColor = GetColor(value);// value == 0 ? Brushes.Yellow : (value == 1 ?  Brushes.Lime : value  == 3 ? Brushes.White : Brushes.Red);
                ResultStr = GetResultStr(value);// value == 0 ? "校验中" :( value == 1 ? "成功" : value == 3 ? "无条码": "失败");
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(nameof(Result)));
            }
        }
        [SugarColumn(IsIgnore = true)] // 忽略此属性
        public string ResultStr
        {
            get
            {
                return resultStr;
            }
            set
            {
                resultStr = value;
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(nameof(ResultStr)));

            }
        }

        [SugarColumn(IsIgnore = true)] // 忽略此属性 
        public SolidColorBrush ResultColor
        {
            get
            {
                return resultColor;
            }
            set
            {
                resultColor = value;
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(nameof(ResultColor)));
            }
        }

        public event PropertyChangedEventHandler PropertyChanged;

        private SolidColorBrush GetColor(int result)
        {
            switch (result)
            {
                case 0:
                    return Brushes.Yellow;
                case 1:
                    return Brushes.Lime;
                case 2:
                    return Brushes.Red;
                case 3:
                    return Brushes.White;
                case 4:
                    return Brushes.DarkRed;

                default:
                    return Brushes.White;
            }
        }

        private string GetResultStr(int result)
        {
            switch (result)
            {
                case 0:
                    return "校验中";
                case 1:
                    return "成功";
                case 2:
                    return "校验失败";
                case 3:
                    return "无条码";
                case 4:
                    return "扫码NG";


                default:
                    return "校验中";
            }
        }
    }

    public class wcs_fullscan_data_h
    {


        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]


        public int Id { get; set; }
        /// <summary>
        /// 托盘条码
        /// </summary>
        public string TrayCode { get; set; }
        /// <summary>
        /// 通道号
        /// </summary>
        public int ChannelNo { get; set; }
        /// <summary>
        /// mes获取的电芯条码
        /// </summary>
        public string BatteryCode { get; set; }
        /// <summary>
        /// 面扫获取的电芯条码
        /// </summary>
        public string FullsacnBtCode
        {
            get; set;
        }
        public DateTime UpdateTime { get; set; }
        /// <summary>
        /// 比较结果
        /// </summary>
        public int Result
        {
            get; set;
        }

    }
}
