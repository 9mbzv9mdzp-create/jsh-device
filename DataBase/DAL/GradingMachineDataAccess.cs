using Communication.Configs;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.DAL
{
    /// <summary>
    /// 分档机数据访问(骨架)：电芯分档结果、托盘绑定数据在此落库
    /// TODO: 按实际表结构在 DataBase.Entity 新建实体(如 wcs_grading_test)后补充增查方法
    /// </summary>
    public class GradingMachineDataAccess : BaseDataAccess
    {
        public GradingMachineDataAccess() : base((DBConfig)null)
        {
            throw new NotSupportedException("不支持无参构造调用");
        }
        public GradingMachineDataAccess(DBConfig config) : base(config)
        {
        }
        /// <summary>
        /// SQLite 专属配置构造
        /// </summary>
        public GradingMachineDataAccess(SqliteConfig config) : base(config)
        {
        }

        //   TODO: 示例——添加分档数据
        public bool AddGradingTest(wcs_gradestacking_test data)
        {
            return Db.Insertable<wcs_gradestacking_test>(data).ExecuteCommand() > 0;
        }

        /// <summary>
        /// 数据页面历史查询(骨架占位，返回空表；实现后列名中文化参考 ConstraintMachineDataAccess)
        /// </summary>
        public DataTable GetDTGrading(string traycode, string cellcode, string startTime, string endTime)
        {

            // TODO: 按托盘条码/电芯条码/时间范围查询分档历史
            // return new DataTable();

            var list = Db.Queryable<wcs_gradestacking_h>();
            if (!string.IsNullOrWhiteSpace(traycode)) list = list.Where(x => x.TrayCode.Contains(traycode));
            if (!string.IsNullOrWhiteSpace(cellcode)) list = list.Where(x => x.BatteryCode.Contains(cellcode));
            if (!string.IsNullOrWhiteSpace(startTime) && DateTime.TryParse(startTime, out DateTime st)) list = list.Where(x => x.TestTime >= st);
            if (!string.IsNullOrWhiteSpace(endTime) && DateTime.TryParse(endTime, out DateTime et)) list = list.Where(x => x.TestTime < et.AddDays(1));
            var dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayType = x.TrayType,
                TrayCode = x.TrayCode,
                Channel = x.ChannelNo,
                CellCode = x.BatteryCode, 
                TestTime = x.TestTime, 
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayType"].ColumnName = "托盘类型";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["Channel"].ColumnName = "通道";
            dt.Columns["CellCode"].ColumnName = "电芯条码"; 
            dt.Columns["TestTime"].ColumnName = "测试时间";
            return dt;
        }
    }
}
