

using System.Collections.Generic;

namespace Model.Msa
{
    public class GrrData
    {
        public int ChannelNo { get; set; }
        public int BatteryCode { get; set; }
    }
    public class GrrDataModel
    {

        /// <summary>
        /// Msa的检测名称
        /// </summary>
        public string MsaName { get; set; }

        /// <summary>
        /// Msa的范围
        /// </summary>
        public string MsaRange { get; set; }


        /// <summary>
        /// 工位维度 条码(零件)维度 重复次数维度
        /// </summary>
        public string[,,] Grrdata { get; set; }


        public   List<List<List<GrrData>>> Datas { get; set; }
        /// <summary>
        /// 容忍度
        /// </summary>
        public decimal tolerance { get; set; }


        /// <summary>
        /// 上规格
        /// </summary>
        public decimal upper_spec { get; set; }


        /// <summary>
        /// 下规格
        /// </summary>
        public decimal lower_spec { get; set; }


        /// <summary>
        /// 类型
        /// </summary>
        public string type { get; set; } = "CROSSED";



        /// <summary>
        /// CROSSED类型 GRR
        /// </summary>
        public string grr_type_cross { get; set; } = "CROSSED";


        /// <summary>
        /// AGREEMENT类型 ARR
        /// </summary>
        public string grr_type_nest { get; set; } = "AGREEMENT";


        /// <summary>
        /// alpha 值
        /// </summary>
        public decimal alpha_value { get; set; } = 0.25m;


        /// <summary>
        /// 学习变量
        /// </summary>
        public decimal study_var { get; set; } = 6m;



        // ----------------计算原始测量数据的基本量 --------------------

        /// <summary>
        /// 几组测量 (工位数量) <br/>
        /// </summary>
        public int operator_num { get; set; }

        /// <summary>
        /// 重复次数 (条码数量)
        /// </summary>
        public int part_num { get; set; }

        /// <summary>
        /// 测量个数（每个工位 条码的重复测量次数）
        /// </summary>
        public int trial_num { get; set; }

        /// <summary>
        /// 总均值
        /// </summary>
        public decimal data_mean { get; set; }

        /// <summary>
        /// 组均值
        /// </summary>

        public List<decimal> op_mean { get; set; }

        /// <summary>
        /// 部件均值
        /// </summary>
        public List<decimal> part_mean { get; set; }

        /// <summary>
        /// 纵向均值
        /// </summary>
        public List<decimal> op_part_mean { get; set; }



        // -------------自由度计算 -----------------



        /// <summary>
        /// 人员自由度
        /// </summary>
        public decimal op_df { get; set; }

        /// <summary>
        /// 部件自由度
        /// </summary>
        public decimal part_df { get; set; }

        /// <summary>
        /// 操作者*部件自由度
        /// </summary>
        public decimal op_part_df { get; set; }

        /// <summary>
        /// 误差自由度
        /// </summary>
        public decimal re_df { get; set; }

        /// <summary>
        /// 总自由度
        /// </summary>
        public decimal total_df { get; set; }




        //--------------平方和计算-------------
        
        /// <summary>
        /// 操作者平方和计算
        /// </summary>
        public decimal op_ss { get; set; } = 0.0m;

        /// <summary>
        /// 部件平方和计算
        /// </summary>
        public decimal part_ss { get; set; } = 0.0m;

        /// <summary>
        /// 总平方和计算
        /// </summary>
        public decimal total_ss { get; set; } = 0.0m;

        /// <summary>
        /// 误差平方和
        /// </summary>
        public decimal re_ss { get; set; } = 0.0m;

        /// <summary>
        /// 交互作用平方和
        /// </summary>
        public decimal op_part_ss { get; set; } = 0.0m;



        // -------------------均方计算,平方和/自由度 --------------------

        /// <summary>
        /// 人员均方计算
        /// </summary>
        public decimal op_ms { get; set; } = 0.0m;

        /// <summary>
        /// 部件均方计算
        /// </summary>
        public decimal part_ms { get; set; } = 0.0m;

        /// <summary>
        /// 操作者*部件均方计算
        /// </summary>
        public decimal op_part_ms { get; set; } = 0.0m;

        /// <summary>
        /// 误差均方计算
        /// </summary>
        public decimal re_ms { get; set; } = 0.0m;



        // --------------- f值计算 ------------
        public decimal op_part_fvalue { get; set; } = 0.0m;



        // --------------- p值计算 ------------
        public decimal p_value { get; set; } = 0.0m;



        // -----------标准差分量计算 -----------

        /// <summary>
        /// 重复性方差计算
        /// </summary>
        public decimal equip_var { get; set; } = 0.0m;

        /// <summary>
        /// 测量者波动方差计算
        /// </summary>
        public decimal op_var { get; set; } = 0.0m;

        /// <summary>
        /// 人员与部件交互作用方差计算
        /// </summary>
        public decimal op_part_var { get; set; } = 0.0m;

        /// <summary>
        /// 方差不为0判断
        /// </summary>
        public decimal part_var { get; set; } = 0.0m;



        // ---------------最终结果计算 ------------


        /// <summary>
        /// 测量系统波动计算
        /// </summary>
        public decimal sigma_ms { get; set; } = 0.0m;


        /// <summary>
        /// 总波动计算
        /// </summary>
        public decimal sigma_total { get; set; } = 0.0m;


        /// <summary>
        /// %R&R计算
        /// </summary>
        public decimal grr { get; set; } = 0.0m;


        /// <summary>
        /// NDC计算
        /// </summary>
        public int ndc { get; set; } = 0;

        /// <summary>
        /// 类型结果
        /// </summary>
        public string resultType { get; set; }

        /// <summary>
        /// Kappa
        /// </summary>
        public decimal kappa { get; set; } = 0.0m;

        /// <summary>
        /// 一致性
        /// </summary>
        public decimal percentOne { get; set; } = 0.0m;


        /// <summary>
        /// %P/T计算
        /// </summary>
        public decimal pt { get; set; } = 0.0m;


        /// <summary>
        /// MSA结果
        /// </summary>
        public string MsaRst { get; set; }
    }
}
