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
    public class wcs_ocv_test
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public int BatteryType { get;set; }
        /// <summary>
        /// 托盘条码
        /// </summary>
        public string TrayCode { get; set; }
        /// <summary>
        /// 电芯编码
        /// </summary>
        public string BatteryCode { get; set; }
        /// <summary>
        /// 通道号
        /// </summary>
        public int ChannelNo { get; set; }
        /// <summary>
        /// 极柱电压，读取电压表从正极柱到负极柱的电池电压。
        /// </summary>
        public float Voltage { get; set; }
        /// <summary>
        /// 测量正极壳电压，正极柱的电压(读取电压表)
        /// <para>接线方式为：正极到壳体</para>
        /// </summary>
        public float PositivePoleV { get; set; }
        /// <summary>
        /// 测量负极壳电压，负极柱的电压(读取电压表)
        /// <para>接线方式为：负极到壳体</para>
        /// </summary>
        public float NegativePoleV { get; set; }
        /// <summary>
        /// 壳电压  
        /// <para>走线：负极到壳体，极柱电压 - 负极柱电压 = 壳电压  </para>
        /// <para>走线：正极到壳体，直接从电压表读取  </para>
        /// </summary>
        public float ShellVoltage { get; set; }
        /// <summary>
        /// 内阻：直接读取内阻表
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
        public DateTime? TestTime { get; set; }
        /// <summary>
        /// 结果：如果OK则只会有1；否则将错误的NG类型用逗号分割。
        /// <para>0 未测试</para>
        /// <para>1 全部OK</para>
        /// <para>2 电压NG</para>
        /// <para>3 壳电压NG</para>
        /// <para>4 正壳电压NG</para>
        /// <para>5 负壳电压NG</para>
        /// <para>6 内阻NG</para>
        /// <para>7  环境温度NG</para>
        /// <para>8  电池温度NG</para>
        /// </summary>
        public string Result
        {
            get;set;
        }
        [SugarColumn(IsIgnore = true)] // 忽略此属性
        public string ResultStr
        {
            get
            {
                if (string.IsNullOrWhiteSpace(Result))
                {
                    return string.Empty;
                }
                StringBuilder sb = new StringBuilder();
                string[] items = Result.Split(',');

                for (int i = 0; i < items.Length; i++)
                {
                    if (int.TryParse(items[i], out var index) && index >= 0 && index < results.Length)
                    {
                        sb.Append(results[index]);
                        if (i < items.Length - 1)
                        {
                            sb.Append(',');
                        }
                    }
                }
                return sb.ToString();
            }
        }

        private string[] results = new string[]
        {
            "未测试",
            "全部OK",
            "电压NG",
            "壳电压NG",
            "正壳电压NG",
            "负壳电压NG", 
            "内阻NG",
            "环境温度NG",
            "电池温度NG",
        }; 
    }

    public class wcs_ocv_test_h
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public int BatteryType { get; set; }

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
        public DateTime InsertTime { get; set; }
    } 
}
