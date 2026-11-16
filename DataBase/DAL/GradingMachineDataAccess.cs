using Communication.Configs;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;

namespace DataBase.DAL
{
    /// <summary>
    /// 分档机数据访问：电芯分档结果、托盘绑定数据落库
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

        // ====== wcs_gradestacking_test 操作 ======

        /// <summary>查询指定托盘的当前组盘电芯数据</summary>
        public List<wcs_gradestacking_test> GetGradestackingTest(int trayType, int channelCount)
        {
            return Db.Queryable<wcs_gradestacking_test>()
                .Where(x => x.TrayType == trayType && x.ChannelNo <= channelCount)
                .OrderBy(x => x.ChannelNo)
                .ToList();
        }

        /// <summary>查询所有托盘的当前组盘数据（启动时加载用）</summary>
        public List<wcs_gradestacking_test> GetAllGradestackingTest()
        {
            return Db.Queryable<wcs_gradestacking_test>().ToList();
        }

        /// <summary>播种指定托盘的空记录（DB 中不存在时初始化用）</summary>
        public void InitGradestackingTest(int trayType, int channelCount)
        {
            var exists = Db.Queryable<wcs_gradestacking_test>()
                .Where(x => x.TrayType == trayType).Count();
            if (exists >= channelCount) return; // 已有足够记录，不重复播种

            var seedList = new List<wcs_gradestacking_test>();
            for (int ch = 1; ch <= channelCount; ch++)
                seedList.Add(new wcs_gradestacking_test
                {
                    TrayType = trayType,
                    ChannelNo = ch,
                    BatteryCode = "",
                    Result = "0",
                    TrayCode = "",
                    TestTime = DateTime.Now
                });
            Db.Insertable(seedList).ExecuteCommand();
        }

        /// <summary>修改单条组盘电芯数据</summary>
        public bool UpdateGradestackingTest(wcs_gradestacking_test item)
        {
            return Db.Updateable<wcs_gradestacking_test>()
                .SetColumns(it => new wcs_gradestacking_test
                {
                    BatteryCode = item.BatteryCode,
                    TestTime = item.TestTime,
                    Result = item.Result,
                    TrayCode = item.TrayCode
                })
                .Where(x => x.TrayType == item.TrayType && x.ChannelNo == item.ChannelNo)
                .ExecuteCommand() > 0;
        }

        /// <summary>删除 TrayType 不在 [minTrayType, maxTrayType] 范围内的残留记录（启动时清理历史数据用）    //2026-11-16</summary>
        public int DeleteInvalidGradestackingTest(int minTrayType, int maxTrayType)    //2026-11-16
        {
            return Db.Deleteable<wcs_gradestacking_test>()
                .Where(x => x.TrayType < minTrayType || x.TrayType > maxTrayType)
                .ExecuteCommand();
        }

        /// <summary>清空指定托盘所有电芯（托盘扫码刷新 / 出盘后重置）</summary>
        public List<wcs_gradestacking_test> ClearOneGradestackingTest(int trayType, int channelCount, string trayCode = "")
        {
            Db.Updateable<wcs_gradestacking_test>()
                .SetColumns(it => new wcs_gradestacking_test
                {
                    BatteryCode = "",
                    TrayCode = trayCode,        //2026-11-16
                    Result = "0",
                    TestTime = DateTime.Now
                })
                .Where(x => x.TrayType == trayType && x.ChannelNo <= channelCount)
                .ExecuteCommand();
            return GetGradestackingTest(trayType, channelCount);
        }

        // ====== wcs_gradestacking_h 历史表操作 ======

        /// <summary>将指定托盘 test 表中有数据的记录搬到 h 历史表（托盘出盘时调用）</summary>
        public int MoveTrayTestToHistory(int trayType, int channelCount)
        {
            var testList = Db.Queryable<wcs_gradestacking_test>()
                .Where(x => x.TrayType == trayType && x.ChannelNo <= channelCount
                            && !string.IsNullOrEmpty(x.BatteryCode))
                .ToList();
            if (testList.Count == 0) return 0;

            var hList = testList.Select(x => new wcs_gradestacking_h
            {
                TrayType = x.TrayType,
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                Result = x.Result,
                TestTime = x.TestTime
            }).ToList();
            Db.Insertable(hList).ExecuteCommand();
            return hList.Count;
        }

        /// <summary>清理 3 个月前的历史记录</summary>
        public bool ClearGradingStackH()
        {
            return Db.Deleteable<wcs_gradestacking_h>()
                .Where(x => x.TestTime < DateTime.Now.AddMonths(-3))
                .ExecuteCommand() > 0;
        }

        // ====== 原有方法 ======

        /// <summary>添加分档数据</summary>
        public bool AddGradingTest(wcs_gradestacking_test data)
        {
            return Db.Insertable<wcs_gradestacking_test>(data).ExecuteCommand() > 0;
        }

        /// <summary>
        /// 数据页面历史查询
        /// </summary>
        public DataTable GetDTGrading(string traycode, string cellcode, string startTime, string endTime)
        {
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
