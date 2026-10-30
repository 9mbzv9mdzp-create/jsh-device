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
    public class ConstraintMachineDataAccess: BaseDataAccess
    {
        public ConstraintMachineDataAccess() : base((DBConfig)null)
        {
            throw new NotSupportedException("不支持无参构造调用");
        }
        public ConstraintMachineDataAccess(DBConfig config) : base(config)
        {
        }
        /// <summary>
        /// SQLite 专属配置构造
        /// </summary>
        public ConstraintMachineDataAccess(SqliteConfig config) : base(config)
        {
        }

        /// <summary>
        /// 添加单条拘束机出盘测试数据
        /// </summary>
        public bool AddConstraintTest(wcs_constraint_test data)
        {
            return Db.Insertable<wcs_constraint_test>(data).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 查询拘束机出盘测试历史(DataTable，列名中文化)
        /// </summary>
        public DataTable GetDTConstraintTest(string traycode, string cellcode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_constraint_test>();
            if (!string.IsNullOrWhiteSpace(traycode)) list = list.Where(x => x.TrayCode.Contains(traycode));
            if (!string.IsNullOrWhiteSpace(cellcode)) list = list.Where(x => x.CellCode.Contains(cellcode));
            if (!string.IsNullOrWhiteSpace(startTime) && DateTime.TryParse(startTime, out DateTime st)) list = list.Where(x => x.TestTime >= st);
            if (!string.IsNullOrWhiteSpace(endTime) && DateTime.TryParse(endTime, out DateTime et)) list = list.Where(x => x.TestTime < et.AddDays(1));
            var dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayCode = x.TrayCode,
                CellCode = x.CellCode,
                Channel = x.Channel,
                Process = x.Process,
                TestTime = x.TestTime,
                ConstraintPress = x.ConstraintPress,
                ConstraintStroke = x.ConstraintStroke,
                AxisPos = x.AxisPos,
                AxisPress = x.AxisPress,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["CellCode"].ColumnName = "电芯条码";
            dt.Columns["Channel"].ColumnName = "通道";
            dt.Columns["Process"].ColumnName = "工艺";
            dt.Columns["TestTime"].ColumnName = "测试时间";
            dt.Columns["ConstraintPress"].ColumnName = "拘束压力";
            dt.Columns["ConstraintStroke"].ColumnName = "拘束行程";
            dt.Columns["AxisPos"].ColumnName = "加压轴位置";
            dt.Columns["AxisPress"].ColumnName = "加压轴压力";
            return dt;
        }
    }
}
