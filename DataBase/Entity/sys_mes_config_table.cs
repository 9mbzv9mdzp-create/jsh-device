using SqlSugar;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.Entity
{
    public class sys_mes_config_table
    {
        /// <summary>
        /// 主键，新津Catl的为：001CB6H000000，按照现场修改
        /// </summary>
        [DisplayName("主键")]
        public string CellFlag { get; set; }
        /// <summary>
        /// 接口名或者测试类型；根据接口上传指定参数
        /// </summary>
        [DisplayName("接口名")]
        public string mes_interfacename { get; set; }
        /// <summary>
        /// 上传所需参数名称
        /// </summary>
        [DisplayName("上传所需参数名称")]
        public string mes_ParamName { get; set; }
        /// <summary>
        /// 上传所需参数值
        /// </summary>
        [DisplayName("上传所需参数值")]
        public string mes_ParamValue { get; set; }
        /// <summary>
        /// 暂时未用
        /// </summary>
        public string mes_ParamEnable { get; set; }
        /// <summary>
        /// 接口说明
        /// </summary>
        [DisplayName("接口说明")]
        public string description { get; set; }

        public override string ToString()
        {
            return $"{CellFlag}_{mes_interfacename}_{mes_ParamName}_{mes_ParamValue}_{mes_ParamEnable}_{description}";
        }
    } 
}
