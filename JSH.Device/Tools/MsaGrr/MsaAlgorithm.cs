using Model.Msa;
using MathNet.Numerics.Distributions;
using System;


namespace MsaGrr
{
    public static class ConverHelper
    {
        /// <summary>
        ///  该字段含义为无效的decimal <br/>
        /// </summary>
        public const decimal InvalidDecimalValue = decimal.MinValue;
    }
    public class MsaAlgorithm
    {
        //GrrModel
        public GrrDataModel GrrModel;
        public CalcMsaFun CalcMsa = new CalcMsaFun();

        /// <summary>
        /// 初始化构造函数
        /// </summary>
        public MsaAlgorithm(GrrDataModel GrrModel)
        {
            this.GrrModel = GrrModel;
        }


        /// <summary>
        /// 执行计算逻辑
        /// </summary>
        public GrrDataModel InitCalcGrr()
        {
            grr_cal(GrrModel);
            df_cal(GrrModel);
            sum_square_cal(GrrModel);
            mean_square_cal(GrrModel);
            f_value_cal(GrrModel);
            p_value_cal(GrrModel);
            sigma_cal(GrrModel);
            final_cal(GrrModel);

            return GrrModel;
        }

        /// <summary>
        /// 计算原始测量数据的基本量，如op数量、part数量、tolerance等
        /// </summary>
        public void grr_cal(GrrDataModel GrrModel, bool full_result = true)
        {
            GrrModel.operator_num = GrrModel.Grrdata.GetLength(0);
            GrrModel.part_num = GrrModel.Grrdata.GetLength(1);
            GrrModel.trial_num = GrrModel.Grrdata.GetLength(2);
            GrrModel.data_mean = CalcMsa.CalcAvg(GrrModel.Grrdata);

            GrrModel.op_mean = CalcMsa.CalcAvgOp(GrrModel.Grrdata);
            GrrModel.op_part_mean = CalcMsa.CalcAvgPart(GrrModel.Grrdata);
            GrrModel.part_mean = CalcMsa.CalcAvgOpAndPart(GrrModel.Grrdata, GrrModel.part_num, GrrModel.operator_num);

            if (GrrModel.tolerance == 0)
            {
                decimal upper_spec = GrrModel.upper_spec;   //# 上规格线
                decimal lower_spec = GrrModel.lower_spec;   // # 下规格线

                if (upper_spec == ConverHelper.InvalidDecimalValue && lower_spec == ConverHelper.InvalidDecimalValue)
                {
                    //SystemLogCommon.SystemLog("GRR计算", "上下规格线不能同时为空!");
                    return;
                }
                else if (upper_spec == ConverHelper.InvalidDecimalValue) // && lower_spec != ConverHelper.invalidDecimal
                {
                    GrrModel.tolerance = Math.Abs(GrrModel.data_mean - lower_spec) * 2;
                }
                else if (lower_spec == ConverHelper.InvalidDecimalValue) // && upper_spec != ConverHelper.invalidDecimal
                {
                    GrrModel.tolerance = Math.Abs(GrrModel.data_mean - upper_spec) * 2;
                }
                else // upper_spec != ConverHelper.invalidDecimal && lower_spec != ConverHelper.invalidDecimal
                {
                    GrrModel.tolerance = upper_spec - lower_spec;
                }

                if (GrrModel.tolerance <= 0)
                {
                    //SystemLogCommon.SystemLog("GRR计算", "容忍度不能小于或者等于0");
                    return;
                }
            }
        }

        /// <summary>
        /// 自由度计算
        /// </summary>
        public void df_cal(GrrDataModel GrrModel)
        {
            GrrModel.op_df = GrrModel.operator_num - 1;
            GrrModel.part_df = GrrModel.part_num - 1;

            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                GrrModel.op_part_df = (GrrModel.operator_num - 1) * (GrrModel.part_num - 1);
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                GrrModel.op_part_df = GrrModel.operator_num * (GrrModel.part_num - 1);
            }

            GrrModel.re_df = GrrModel.operator_num * GrrModel.part_num * (GrrModel.trial_num - 1);
            GrrModel.total_df = GrrModel.operator_num * GrrModel.part_num * GrrModel.trial_num - 1;
        }

        /// <summary>
        /// 平方和计算
        /// </summary>
        /// <param name="GrrModel"></param>
        public void sum_square_cal(GrrDataModel GrrModel)
        {

            //操作者平方和计算，SS_O
            if (GrrModel.operator_num == 1)
            {
                GrrModel.op_ss = 0.0m;
            }
            else
            {
                decimal temp = 0;

                foreach (var item in GrrModel.op_mean)
                {
                    temp += (decimal)Math.Pow((double)(item - GrrModel.data_mean), 2);
                }

                GrrModel.op_ss = GrrModel.part_num * GrrModel.trial_num * temp;
            }


            //部件平方和计算，SS_P
            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                decimal temp = 0m;

                foreach (var item in GrrModel.part_mean)
                {
                    temp += Convert.ToDecimal(Math.Pow((double)(item - GrrModel.data_mean), 2));
                }

                GrrModel.part_ss = GrrModel.trial_num * GrrModel.operator_num * temp;
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                GrrModel.part_ss = 0.0m;
            }

            //总平方和计算，SS_T
            GrrModel.total_ss = CalcMsa.CalcTotalSS(GrrModel.Grrdata, GrrModel.data_mean);

            //误差平方和，SS_RE
            GrrModel.re_ss = CalcMsa.CalcTotalRE(GrrModel.Grrdata, GrrModel.op_part_mean);

            //交互作用平方和，SS_OP
            GrrModel.op_part_ss = GrrModel.total_ss - (GrrModel.part_ss + GrrModel.op_ss + GrrModel.re_ss);


            //decimal identify =
            //    GrrModel.data_mean * GrrModel.data_mean * GrrModel.operator_num * GrrModel.part_num * GrrModel.trial_num +
            //    GrrModel.op_part_mean.Sum(x => x * x) * GrrModel.trial_num  -
            //    GrrModel.op_mean.Sum(x => x * x) * GrrModel.part_num * GrrModel.trial_num -
            //    GrrModel.operator_num * GrrModel.part_mean.Sum(x => x * x) * GrrModel.trial_num;
            //if (GrrModel.op_part_ss != identify )
            //{
            //    //Todo
            //}
        }


        /// <summary>
        /// 均方计算，平方和/自由度
        /// </summary>
        /// <param name="GrrModel"></param>
        public void mean_square_cal(GrrDataModel GrrModel)
        {
            //人员均方计算
            if (GrrModel.operator_num != 1)
                GrrModel.op_ms = GrrModel.op_ss / GrrModel.op_df;

            //部件均方计算
            GrrModel.part_ms = GrrModel.part_ss / GrrModel.part_df;

            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                if (GrrModel.operator_num == 1)
                {
                    GrrModel.op_part_ms = 0.0m;
                }
                else
                {
                    GrrModel.op_part_ms = GrrModel.op_part_ss / GrrModel.op_part_df;
                }
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                GrrModel.op_part_ms = GrrModel.op_part_ss / GrrModel.op_part_df;
            }

            // 误差均方计算
            GrrModel.re_ms = GrrModel.re_ss / GrrModel.re_df;
        }

        /// <summary>
        /// F值计算，MS_OP/MS_RE
        /// </summary>
        /// <param name="GrrModel"></param>
        public void f_value_cal(GrrDataModel GrrModel)
        {

            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                if (GrrModel.operator_num == 1)
                {
                    GrrModel.op_part_fvalue = 0.0m;
                }
                else
                {
                    if (GrrModel.re_ms == 0.0m)
                    {
                        // 理论上当re_ms=0时，op_part_fvalue为空值，为便于后续计算，此处直接=0
                        GrrModel.op_part_fvalue = 0.0m;
                    }
                    else
                    {
                        GrrModel.op_part_fvalue = GrrModel.op_part_ms / GrrModel.re_ms;
                    }
                }
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                GrrModel.op_part_fvalue = GrrModel.op_part_ms / GrrModel.re_ms;
            }
        }


        /// <summary>
        /// P值计算
        /// </summary>
        /// <param name="GrrModel"></param>
        public void p_value_cal(GrrDataModel GrrModel)
        {
            if (GrrModel.operator_num == 1 || GrrModel.re_ms == 0.0m)
            {
                GrrModel.p_value = 0.0m;
            }
            else
            {
                GrrModel.p_value = Convert.ToDecimal(1 - FisherSnedecor.CDF((double)GrrModel.op_part_df, (double)GrrModel.re_df, (double)GrrModel.op_part_fvalue));
            }
        }

        /// <summary>
        /// 标准差分量计算
        /// </summary>
        /// <param name="GrrModel"></param>
        public void sigma_cal(GrrDataModel GrrModel)
        {
            // 重复性方差计算
            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                if (GrrModel.p_value < GrrModel.alpha_value)
                {
                    GrrModel.equip_var = GrrModel.re_ms;
                }
                else
                {
                    GrrModel.equip_var = (GrrModel.re_ss + GrrModel.op_part_ss) / (GrrModel.re_df + GrrModel.op_part_df);
                }
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                GrrModel.equip_var = GrrModel.re_ms;
            }

            //测量者波动方差计算
            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                if (GrrModel.operator_num != 1)
                {
                    if (GrrModel.p_value <= GrrModel.alpha_value)
                    {
                        if (GrrModel.op_ms < GrrModel.op_part_ms)
                        {
                            GrrModel.op_var = 0.0m;
                        }
                        else
                        {
                            GrrModel.op_var = Math.Abs(GrrModel.op_ms - GrrModel.op_part_ms) / (GrrModel.part_num * GrrModel.trial_num);
                        }
                    }
                    else
                    {
                        if (GrrModel.op_ms < GrrModel.equip_var)
                        {
                            GrrModel.op_var = 0.0m;
                        }
                        else
                        {
                            GrrModel.op_var = (GrrModel.op_ms - GrrModel.equip_var) / (GrrModel.part_num * GrrModel.trial_num);
                        }
                    }
                }
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                if (GrrModel.op_ms < GrrModel.op_part_ms)
                {
                    GrrModel.op_var = 0.0m;
                }
                else
                {
                    GrrModel.op_var = (GrrModel.op_ms - GrrModel.op_part_ms) / (GrrModel.part_num * GrrModel.trial_num);
                }
            }


            //部件波动方差计算
            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                if (GrrModel.operator_num == 1)
                {
                    GrrModel.part_var = (GrrModel.part_ms - GrrModel.re_ms) / GrrModel.trial_num;
                }
                else
                {
                    if (GrrModel.p_value <= GrrModel.alpha_value)
                    {
                        GrrModel.part_var = (GrrModel.part_ms - GrrModel.op_part_ms) / (GrrModel.trial_num * GrrModel.operator_num);
                    }
                    else
                    {
                        GrrModel.part_var = (GrrModel.part_ms - GrrModel.equip_var) / (GrrModel.trial_num * GrrModel.operator_num);
                    }
                }
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                if (GrrModel.op_part_ms < GrrModel.re_ms)
                {
                    GrrModel.part_var = 0.0m;
                }
                else
                {
                    GrrModel.part_var = (GrrModel.op_part_ms - GrrModel.re_ms) / GrrModel.trial_num;
                }
            }


            //人员与部件交互作用方差计算
            if (GrrModel.type == GrrModel.grr_type_cross)
            {
                if (GrrModel.p_value <= GrrModel.alpha_value)
                {
                    if (GrrModel.op_part_ms < GrrModel.re_ms)
                    {
                        GrrModel.op_part_var = 0.0m;
                    }
                    else
                    {
                        GrrModel.op_part_var = (GrrModel.op_part_ms - GrrModel.re_ms) / GrrModel.trial_num;
                    }
                }
                else
                {
                    GrrModel.op_part_var = 0.0m;
                }
            }
            else if (GrrModel.type == GrrModel.grr_type_nest)
            {
                GrrModel.op_part_var = 0.0m;
            }


            //方差不为0判断
            if (GrrModel.equip_var < 0.0m)
                GrrModel.equip_var = 0;

            if (GrrModel.op_var < 0.0m)
                GrrModel.op_var = 0;

            if (GrrModel.op_part_var < 0.0m)
                GrrModel.op_part_var = 0;

            if (GrrModel.part_var < 0.0m)
                GrrModel.part_var = 0;
        }


        /// <summary>
        /// 最终结果计算
        /// </summary>
        /// <param name="GrrModel"></param>
        public void final_cal(GrrDataModel GrrModel)
        {

            //测量系统波动计算
            GrrModel.sigma_ms = Convert.ToDecimal(Math.Sqrt(Convert.ToDouble(GrrModel.op_var + GrrModel.op_part_var + GrrModel.equip_var)));

            //总波动计算
            GrrModel.sigma_total = Convert.ToDecimal(Math.Sqrt(Convert.ToDouble(Convert.ToDecimal(Math.Pow((double)GrrModel.sigma_ms, 2)) + GrrModel.part_var)));

            //%R&R计算
            if (GrrModel.sigma_total != 0)
                GrrModel.grr = GrrModel.sigma_ms / GrrModel.sigma_total;

            //NDC计算
            if (GrrModel.sigma_ms != 0)
                GrrModel.ndc = (int)Math.Floor(Convert.ToDecimal(Math.Sqrt(Convert.ToDouble(2 * GrrModel.part_var))) / GrrModel.sigma_ms);

            if (GrrModel.ndc == 0)
                GrrModel.ndc = 1;

            //pt计算 
            if (GrrModel.tolerance != 0)
                GrrModel.pt = (GrrModel.study_var * GrrModel.sigma_ms) / GrrModel.tolerance;
        }
    }
}
