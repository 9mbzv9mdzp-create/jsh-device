using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.Entity.AVIC_OCV
{
    public class avic_ocv_test
    {
        public int ID {  get; set; }
        /// <summary>
        /// 托盘条码
        /// </summary>
        public string TrayCode { get; set; }
        /// <summary>
        /// 电芯条码
        /// </summary>
        public string BatteryCode { get; set; }
        /// <summary>
        /// 通道号
        /// </summary>
        public int ChannelNo { get; set; }
        /// <summary>
        /// 电压
        /// </summary>
        public float Voltage { get; set; }
        /// <summary>
        /// 正极壳压
        /// </summary>
        public float PositivePoleV { get;set; }
        /// <summary>
        /// 负极壳压
        /// </summary>
        public float NegativePoleV { get; set; }
        /// <summary>
        /// 壳电压
        /// </summary>
        public float ShellVoltage { get; set; }
        /// <summary>
        /// 内阻
        /// </summary>
        public float Resistance { get; set; }
        /// <summary>
        /// 环境温度
        /// </summary>
        public float EnvTemperature { get; set; }
        /// <summary>
        /// 电池温度
        /// </summary>
        public float CellTemperature { get; set; }
        /// <summary>
        /// 测试时间
        /// </summary>
        public DateTime? TestTime { get; set; }
        /// <summary>
        /// 测试结果  0：未测试、1：测试ok、2：测试ng、3：已分选
        /// </summary>
        public string Result { get; set; }
    }
    public class avic_ocv_test_h
    {
        public int ID { get; set; }
        public string TrayCode { get; set; }
        public string BatteryCode { get; set; }
        public int? ChannelNo { get; set; }
        public float? Voltage { get; set; }
        public float? PositivePoleV { get; set; }
        public float? NegativePoleV { get; set; }
        public float? ShellVoltage { get; set; }
        public float? Resistance { get; set; }
        public float? EnvTemperature { get; set; }
        public float? CellTemperature { get; set; }
        public DateTime? TestTime { get; set; }
        public string Result { get; set; }
    }
}
