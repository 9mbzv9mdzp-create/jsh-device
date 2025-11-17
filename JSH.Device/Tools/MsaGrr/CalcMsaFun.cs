
using System;
using System.Collections.Generic;
using System.Globalization;

namespace MsaGrr
{
    public class CalcMsaFun
    {/// <summary>
     /// 计算均值
     /// </summary>
     /// <param name="GrrModel"></param>
     /// <returns></returns>
        public decimal CalcAvg(string[,,] data)
        {
            decimal Total = 0; int Count = 0;

            // 通过索引直接给数组元素赋值
            for (int i = 0; i < data.GetLength(0); i++) // 遍历第一个维度（块）
            {
                for (int j = 0; j < data.GetLength(1); j++) // 遍历第二个维度（行）
                {
                    for (int k = 0; k < data.GetLength(2); k++) // 遍历第三个维度（列）
                    {
                        Total += Decimal.Parse(data[i, j, k], NumberStyles.Any, CultureInfo.InvariantCulture);
                        Count++;
                    }
                }
            }

            decimal AvgData = Total / Count;

            return AvgData;
        }

        /// <summary>
        /// 计算重复测量的均值
        /// </summary>
        /// <param name="data"></param>
        /// <returns>list&lt;&gt;(operator_num);</returns>
        public List<decimal> CalcAvgOp(string[,,] data)
        {
            List<decimal> avgList = new List<decimal>();

            for (int i = 0; i < data.GetLength(0); i++) // 遍历第一个维度（块）
            {
                decimal Total = 0; int Count = 0;

                for (int j = 0; j < data.GetLength(1); j++) //  遍历第二个维度（行）
                {
                    for (int k = 0; k < data.GetLength(2); k++) // 遍历第三个维度（列）
                    {
                        Total += Decimal.Parse(data[i, j, k], NumberStyles.Any, CultureInfo.InvariantCulture);
                        Count++;
                    }
                }

                decimal AvgData = Total / Convert.ToDecimal(Count);
                avgList.Add(AvgData);
            }

            return avgList;
        }

        /// <summary>
        /// 计算没组3个数据的均值
        /// </summary>
        /// <param name="data"></param>
        /// <returns>
        /// list&lt;&gt;(part_num * operator_num); <br/>
        /// avg[i][j] = avg[i*part_num+j]
        /// </returns>
        public List<decimal> CalcAvgPart(string[,,] data)
        {
            List<decimal> avgList = new List<decimal>();

            for (int i = 0; i < data.GetLength(0); i++) // 遍历第一个维度（块）
            {
                for (int j = 0; j < data.GetLength(1); j++) //  遍历第二个维度（行）
                {
                    decimal Total = 0; int Count = 0;
                    for (int k = 0; k < data.GetLength(2); k++) // 遍历第三个维度（列）
                    {
                        Total += Decimal.Parse(data[i, j, k], NumberStyles.Any, CultureInfo.InvariantCulture);
                        Count++;
                    }

                    decimal AvgData = Total / Convert.ToDecimal(Count);
                    avgList.Add(AvgData);
                }
            }

            return avgList;
        }


        /// <summary>
        /// 纵向计算均值
        /// </summary>
        /// <param name="data"></param>
        /// <param name="part_num"></param>
        /// <param name="operator_num"></param>
        /// <returns>list&lt;&gt;(part_num);</returns>
        public List<decimal> CalcAvgOpAndPart(string[,,] data, int part_num, int operator_num)
        {
            List<decimal> RstInfo = new List<decimal>();

            for (int i = 0; i < part_num; i++)
            {
                List<decimal> RstObj = new List<decimal>();

                for (int j = 0; j < operator_num; j++)
                {
                    for (int k = 0; k < data.GetLength(2); k++) // 遍历第三个维度（列）
                    {
                        RstObj.Add(Decimal.Parse(data[j, i, k], NumberStyles.Any, CultureInfo.InvariantCulture));
                    }
                }

                decimal total = 0; int Count = 0;

                foreach (var item in RstObj)
                {
                    total += item;
                }

                RstInfo.Add(total / Convert.ToDecimal(RstObj.Count));
            }

            return RstInfo;
        }



        /// <summary>
        /// 总平方和计算
        /// </summary>
        /// <param name="GrrModel"></param>
        /// <returns>$$ \sigma (x-x_mean)^2 $$</returns>
        public decimal CalcTotalSS(string[,,] data, decimal data_mean)
        {
            decimal total_ss = 0;

            // 通过索引直接给数组元素赋值
            for (int i = 0; i < data.GetLength(0); i++) // 遍历第一个维度（块）
            {
                for (int j = 0; j < data.GetLength(1); j++) // 遍历第二个维度（行）
                {
                    for (int k = 0; k < data.GetLength(2); k++) // 遍历第三个维度（列）
                    {
                        Decimal decimalValue = Decimal.Parse(data[i, j, k], NumberStyles.Any, CultureInfo.InvariantCulture);
                        total_ss += Convert.ToDecimal(Math.Pow(Convert.ToDouble(decimalValue - data_mean), 2));
                    }
                }
            }

            return total_ss;
        }


        /// <summary>
        /// 误差平方和
        /// </summary>
        /// <param name="GrrModel"></param>
        /// <returns></returns>
        public decimal CalcTotalRE(string[,,] data, List<decimal> op_part_mean)
        {
            decimal total_re = 0; int count = 0;

            // 通过索引直接给数组元素赋值
            for (int i = 0; i < data.GetLength(0); i++) // 遍历第一个维度（块）
            {
                for (int j = 0; j < data.GetLength(1); j++) // 遍历第二个维度（行）
                {
                    for (int k = 0; k < data.GetLength(2); k++) // 遍历第三个维度（列）
                    {
                        Decimal decimalValue = Decimal.Parse(data[i, j, k], NumberStyles.Any, CultureInfo.InvariantCulture);

                        total_re += Convert.ToDecimal(Math.Pow((double)(decimalValue - op_part_mean[count]), 2));
                    }

                    count++;
                }
            }

            return total_re;
        }
    }
}
