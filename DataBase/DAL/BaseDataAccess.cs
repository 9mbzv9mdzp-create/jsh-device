using Communication.Configs;
using DataBase.Core;
using DataBase.Entity;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using SqlSugar;
using System.Data;
using System.Collections.ObjectModel;
using System.Runtime.Remoting.Channels;
using Mysqlx.Session;
using System.Collections;

namespace DataBase.DAL
{ 
    public class BaseDataAccess : GetDBBase 
    {
        public BaseDataAccess(DBConfig config) : base(config)
        {

        }
        /// <summary>
        /// SQLite 专属配置构造
        /// </summary>
        public BaseDataAccess(SqliteConfig config) : base(config)
        {

        }

        public string GetDatabaseUsage()
        {
            // SQLite 为本地文件库，直接按数据库文件大小计算（MySQL 的 information_schema 在 SQLite 不存在）
            if (Config.DbType == Communication.Configs.DBType.Sqllite)
            {
                var dbPath = Config.DbName;
                if (string.IsNullOrWhiteSpace(dbPath)) return "0 MB";
                if (!System.IO.Path.IsPathRooted(dbPath))
                {
                    dbPath = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, dbPath);
                }
                var fi = new System.IO.FileInfo(dbPath);
                if (!fi.Exists) return "0 MB";
                double mb = fi.Length / 1024.0 / 1024.0;
                return mb >= 1024 ? $"{mb / 1024:0.00} G" : $"{mb:0.00} MB";
            }

            string sql = $@"
            SELECT 
                CASE 
                    WHEN SUM(data_length + index_length) >= 0.9 * 1024 * 1024 * 1024 THEN 
                        CONCAT(ROUND(SUM(data_length + index_length) / (1024 * 1024 * 1024), 2), ' G')
                    ELSE 
                        CONCAT(ROUND(SUM(data_length + index_length) / (1024 * 1024), 2), ' MB')
                END AS formatted_size
            FROM information_schema.tables
            WHERE table_schema = '{Db.Ado.Connection.Database}';";
            return Db.Ado.GetString (sql);
         
        }
        public List<wcs_device_config_detail> GetDeviceConfigDetails()
        {
            return Db.Queryable<wcs_device_config_detail>().ToList();
        }

        public List<wcs_ocv_meter> GetMeters()
        {
            return Db.Queryable<wcs_ocv_meter>().ToList();
        }
        public List<wcs_alarm_dic> GetAlarms(int DeviceID)
        {
            return Db.Queryable<wcs_alarm_dic>().ToList();
        }
        /// <summary>
        /// 根据设备编号更新对应的键值对配置 
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="deviceId"></param>
        /// <param name="target"></param>
        /// <returns></returns>
        public T UpdateKeyValueConfigs<T>(int deviceId, T target = null) where T : class, new()
        {
            Type type = typeof(T);
            if(target == null)
            {
                target = new T();
            } 

            List<wcs_key_value_config> keyValues = new List<wcs_key_value_config>();
            foreach (var property in type.GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.DeclaredOnly))
            {
                keyValues.Add(new wcs_key_value_config()
                {
                    DeviceId = deviceId,
                    ConfigKey = property.Name,
                    ConfigValue = property.GetValue(target)?.ToString()
                });
            }
             
            Db.Storageable(keyValues)
              .WhereColumns(a => new { a.DeviceId, a.ConfigKey }) // 指定唯一键
              .ExecuteCommand();
            return target;
        }
        /// <summary>
        /// 根据设备编号获取对应的配置信息
        /// <para>如果数据不存在的情况 会自动添加</para>
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="EquipmentId"></param>
        /// <returns></returns>
        public T GetKeyValueConfigs<T>(int EquipmentId) where T : class, new()
        {
            //查询配置
            var value = Db.Queryable<wcs_key_value_config>()
                          .Where(it => it.DeviceId == EquipmentId)
                          .ToList();

            Type type = typeof(T);
            var target = new T();

            if (value.Count == 0)
            {
                return UpdateKeyValueConfigs(EquipmentId, target);
            }

            // 获取转换
            foreach (var property in type.GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.DeclaredOnly))
            {
                var keyValue = value.FirstOrDefault(a => a.ConfigKey == property.Name);
                if (keyValue == null) continue;
                //这里类型不对 会抛出异常
                property.SetValue(
                    target, property.PropertyType.IsEnum ?
                    Enum.Parse(property.PropertyType, keyValue.ConfigValue ?? "0") :
                    Convert.ChangeType(keyValue.ConfigValue, property.PropertyType));

            }

            return target;
        }

        public bool InsertUploadOutput(string switchTime)
        {
            var startTime = DateTime.Parse($"{DateTime.Now.ToString("yyyy-MM-dd")} {switchTime}").Subtract(TimeSpan.FromHours(12)).ToString("yyyy-MM-dd HH:mm:ss");
            var endTime = DateTime.Parse($"{DateTime.Now.ToString("yyyy-MM-dd")} {switchTime}").ToString("yyyy-MM-dd HH:mm:ss");
            return Db.Insertable(new sys_uploadoutput_status()
            {
                StartTime = startTime,
                EndTime = endTime,
                UploadStatus = 0
            }).ExecuteCommand() > 0;
        }

        public List<sys_uploadoutput_status> GetSysUploadStatus()
        {
            return Db.Queryable<sys_uploadoutput_status>().Where(a => a.UploadStatus == 0)
               .OrderByDescending(a => a.ID).ToList();
        }
        public int UpdataLoadOutputStatus(int id, int status)
        {
            return Db.Updateable<sys_uploadoutput_status>()
                .SetColumns(it => it.UploadStatus == status) // 更新 Status 列
             .Where(it => it.ID == id)             // 根据 Id 条件
             .ExecuteCommand();                    // 执行更新操作
        }

        public List<wcs_screen_config> GetScreenConfig()
        {
            return Db.Queryable<wcs_screen_config>().ToList();
        }
        public List<wcs_screen_config> AddScreenConfig(List<wcs_screen_config> list)
        {
            Db.Insertable<wcs_screen_config>(list).ExecuteCommand();
            return Db.Queryable<wcs_screen_config>().ToList();
        }
        public bool AlarmStart(wcs_alarm_dic alarm)
        {
            return Db.Insertable<wcs_alarm_h>(new wcs_alarm_h()
            {
                AlarmInfo = alarm.AlarmInfo,
                AlarmID = alarm.ID,
                StartFlag = 1,
                SignalDB = alarm.SignalDB,
                StartTime = DateTime.Now, 
                DeviceID=alarm.DeviceID
            }).ExecuteCommand() > 0;
        }
        public wcs_alarm_h AlarmEnd(wcs_alarm_dic alarm)
        {
              Db.Updateable<wcs_alarm_h>()
            .SetColumns(a => new wcs_alarm_h
            {
                EndFlag = 1,
                EndTime = DateTime.Now
            })
            .Where(a => a.AlarmID == alarm.ID && a.EndFlag == 0 && a.DeviceID == alarm.DeviceID).ExecuteCommand();

            return Db.Queryable<wcs_alarm_h>().Where(a => a.AlarmID == alarm.ID).First();
        }
        public bool AlarmEndFromStart( )
        {
            return Db.Updateable<wcs_alarm_h>()
            .SetColumns(a => new wcs_alarm_h
            {
                EndFlag = 3,
                EndTime = DateTime.Now
            })
            .Where(a =>  a.EndFlag == 0)
            .ExecuteCommand() > 0;
        }

        /// <summary>
        /// 获取当前测试的电池
        /// </summary>
        /// <returns></returns>
        public wcs_ocv_test GetCurrentOcvTest()
        {
            return Db.Queryable<wcs_ocv_test>().First();
        }

        /// <summary>
        /// 插入历史记录
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public bool InsertOcvRecrod(wcs_ocv_test data)
        {
          return  Db.Insertable<wcs_ocv_test_h>(new wcs_ocv_test_h()
            {
                BatteryType =data.BatteryType,
                 BatteryCode =data.BatteryCode,
                 ShellVoltage =data.ShellVoltage,
                 CellTemperature =data.CellTemperature,
                 ChannelNo =data.ChannelNo,
                 EnvTemperature =data.EnvTemperature,
                 InsertTime=DateTime.Now,
                 NegativePoleV =data.NegativePoleV,
                 PositivePoleV =data.PositivePoleV,
                 Resistance =data.Resistance,
                 Result =data.Result,
                 TestTime =data.TestTime,
                 TrayCode =data.TrayCode,
                 Voltage = data.Voltage,
                 
            }).ExecuteCommand() > 0;
        }

        /// <summary>
        /// 更新当前ocv测试表
        /// </summary>
        /// <param name="ocvTest"></param>
        /// <returns></returns>
        public bool UpdateOcvTest(wcs_ocv_test ocvTest)
        {
           return  Db.Updateable(ocvTest).Where(a=> a.ID == ocvTest.ID).ExecuteCommand() > 0;
        }

        public wcs_ocv_master GetMasterDate(int type)
        {
            return Db.Queryable<wcs_ocv_master>().Where(a=> a.MasterType==type).First();
        }

       public bool UpdateMasterData(wcs_ocv_master master)
        {
            return Db.Updateable(master).Where(a=> a.ID == master.ID).ExecuteCommand() > 0;
        }
        public bool InsertMastedateH(wcs_ocv_master master)
        {
            return Db.Insertable<wcs_ocv_master_h>(new wcs_ocv_master_h()
            {
                AcutalError = master.AcutalError,
                StandardValue = master.StandardValue,
                ErrorSet = master.ErrorSet,
                OffSet = master.OffSet,
                ChannelNo = master.ChannelNo,
                InsertTime = DateTime.Now,
                TestReuslt = master.TestReuslt,
                TestTime = master.TestTime,
                TestValue = master.TestValue,
            }).ExecuteCommand() > 0;
        }

        #region DeviceData页面数据
        /// <summary>
        /// 获取历史OCV测试数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTOcvTestH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_ocv_test_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayCode = x.TrayCode,
                        BatteryCode = x.BatteryCode,
                        BatteryType = x.BatteryType,
                        ChannelNo = x.ChannelNo,
                        Voltage = x.Voltage,
                        Resistance = x.Resistance,
                        ShellVoltage = x.ShellVoltage,
                        NegativePoleV = x.NegativePoleV,
                        PositivePoleV = x.PositivePoleV,
                        CellTemperature = x.CellTemperature,
                        EnvTemperature = x.EnvTemperature,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["BatteryType"].ColumnName = "电芯类型";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["Voltage"].ColumnName = "极柱电压";
                    dt.Columns["Resistance"].ColumnName = "电阻";
                    dt.Columns["ShellVoltage"].ColumnName = "壳电压";
                    dt.Columns["NegativePoleV"].ColumnName = "负极壳电压";
                    dt.Columns["PositivePoleV"].ColumnName = "正极壳电压";
                    dt.Columns["CellTemperature"].ColumnName = "电池温度";
                    dt.Columns["EnvTemperature"].ColumnName = "环境温度";
                    dt.Columns["TestTime"].ColumnName = "测试时间";
                    dt.Columns["Result"].ColumnName = "测试结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayCode = x.TrayCode,
                BatteryCode = x.BatteryCode,
                BatteryType = x.BatteryType,
                ChannelNo = x.ChannelNo,
                Voltage = x.Voltage,
                Resistance = x.Resistance,
                ShellVoltage = x.ShellVoltage,
                NegativePoleV = x.NegativePoleV,
                PositivePoleV = x.PositivePoleV,
                CellTemperature = x.CellTemperature,
                EnvTemperature = x.EnvTemperature,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();

            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["BatteryType"].ColumnName = "电芯类型";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["Voltage"].ColumnName = "极柱电压";
            dt.Columns["Resistance"].ColumnName = "电阻";
            dt.Columns["ShellVoltage"].ColumnName = "壳电压";
            dt.Columns["NegativePoleV"].ColumnName = "负极壳电压";
            dt.Columns["PositivePoleV"].ColumnName = "正极壳电压";
            dt.Columns["CellTemperature"].ColumnName = "电池温度";
            dt.Columns["EnvTemperature"].ColumnName = "环境温度";
            dt.Columns["TestTime"].ColumnName = "测试时间";
            dt.Columns["Result"].ColumnName = "测试结果";
            return dt;
        }
        /// <summary>
        /// 获取历史校准数据
        /// </summary>
        /// <param name="startTime"></param>
        /// <param name="endTime"></param>
        /// <returns></returns>
        public DataTable GetDTOcvMasterH(string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_ocv_master_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        MasterType = x.MasterType,
                        ChannelNo = x.ChannelNo,
                        StandardValue = x.StandardValue,
                        TestValue = x.TestValue,
                        ErrorSet = x.ErrorSet,
                        AcutalError = x.AcutalError,
                        TestReuslt = x.TestReuslt,
                        OffSet = x.OffSet,
                        TestTime = x.TestTime
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["MasterType"].ColumnName = "校准类型";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["StandardValue"].ColumnName = "标准值";
                    dt.Columns["TestValue"].ColumnName = "测量值";
                    dt.Columns["ErrorSet"].ColumnName = "允许误差";
                    dt.Columns["AcutalError"].ColumnName = "实际误差";
                    dt.Columns["TestReuslt"].ColumnName = "测量结果";
                    dt.Columns["OffSet"].ColumnName = "补偿值";
                    dt.Columns["TestTime"].ColumnName = "测试时间";

                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                MasterType = x.MasterType,
                ChannelNo = x.ChannelNo,
                StandardValue = x.StandardValue,
                TestValue = x.TestValue,
                ErrorSet = x.ErrorSet,
                AcutalError = x.AcutalError,
                TestReuslt = x.TestReuslt,
                OffSet = x.OffSet,
                TestTime = x.TestTime
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["MasterType"].ColumnName = "校准类型";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["StandardValue"].ColumnName = "标准值";
            dt.Columns["TestValue"].ColumnName = "测量值";
            dt.Columns["ErrorSet"].ColumnName = "允许误差";
            dt.Columns["AcutalError"].ColumnName = "实际误差";
            dt.Columns["TestReuslt"].ColumnName = "测量结果";
            dt.Columns["OffSet"].ColumnName = "补偿值";
            dt.Columns["TestTime"].ColumnName = "测试时间";
            return dt;
        }
        /// <summary>
        /// 获取历史报警数据
        /// </summary>
        /// <param name="alarmstr"></param>
        /// <param name="startTime"></param>
        /// <param name="endTime"></param>
        /// <returns></returns>
        public DataTable GetDTAlarmH(int DeviceID,string alarmstr, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_alarm_h>().Where(x => x.DeviceID == DeviceID);
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(alarmstr))
            {
                list = list.Where(x => x.AlarmInfo.Contains(alarmstr));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                list = list.Where(x => x.StartTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.StartTime <= s.AddDays(1));
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                AlarmID = x.AlarmID,
                AlarmInfo = x.AlarmInfo,
                StartTime = x.StartTime,
                EndTime = x.EndTime
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["AlarmID"].ColumnName = "报警编号";
            dt.Columns["AlarmInfo"].ColumnName = "报警内容";
            dt.Columns["StartTime"].ColumnName = "开始时间";
            dt.Columns["EndTime"].ColumnName = "结束时间";
            return dt;
        }

        /// <summary>
        /// 获取历史组盘数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTstackingH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_stacking_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayType = x.TrayType == 1 ? "组盘1" : "组盘2", 
                        TrayCode = x.TrayCode,
                        ChannelNo = x.ChannelNo,
                        BatteryCode = x.BatteryCode,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayType"].ColumnName = "类型"; 
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TestTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayType = x.TrayType == 1 ? "组盘1" : "组盘2", 
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected"; 
            dt.Columns["TrayType"].ColumnName = "类型"; 
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TestTime"].ColumnName = "时间";
            dt.Columns["Result"].ColumnName = "结果";
            return dt;
        }

        /// <summary>
        /// 获取历史容量组盘数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTCapastackingH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_capacitystacking_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayType = x.TrayType == 1 ? "组盘1" : "组盘2", 
                        TrayCode = x.TrayCode,
                        ChannelNo = x.ChannelNo,
                        BatteryCode = x.BatteryCode,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayType"].ColumnName = "类型"; 
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TestTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayType = x.TrayType == 1 ? "组盘1" : "组盘2", 
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayType"].ColumnName = "类型"; 
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TestTime"].ColumnName = "绑定时间";
            dt.Columns["Result"].ColumnName = "绑定结果";
            return dt;
        }


        /// <summary>
        /// 获取历史拆盘数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTBreakH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_break_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayType = x.TrayType == 1 ? "拆盘1" : x.TrayType == 2 ? "拆盘2" : "复测盘",
                        TrayCode = x.TrayCode,
                        ChannelNo = x.ChannelNo,
                        BatteryCode = x.BatteryCode,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayType"].ColumnName = "类型"; 
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TestTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayType = x.TrayType == 1 ? "拆盘1" : x.TrayType == 2 ? "拆盘2" : "复测盘",
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayType"].ColumnName = "类型"; 
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TestTime"].ColumnName = "解绑时间";
            dt.Columns["Result"].ColumnName = "解绑结果";
            return dt;
        }

        /// <summary>
        /// 获取历史容量拆盘数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTCapaBreakH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_capacitybreak_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayType = x.TrayType == 1 ? "拆盘1" : x.TrayType == 2 ? "拆盘2" : "复测盘",
                        TrayCode = x.TrayCode,
                        ChannelNo = x.ChannelNo,
                        BatteryCode = x.BatteryCode,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TestTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayType"].ColumnName = "类型";

            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TestTime"].ColumnName = "解绑时间";
            dt.Columns["Result"].ColumnName = "解绑结果";
            return dt;
        }


        /// <summary>
        /// 获取历史容量分选数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTSortH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_sort_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayType = x.TrayType == 1 ? "分选盘" : "复测盘",
                        TrayCode = x.TrayCode,
                        ChannelNo = x.ChannelNo,
                        BatteryCode = x.BatteryCode,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayType"].ColumnName = "类型";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TestTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayType = x.TrayType == 1 ? "分选盘" : "复测盘",
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayType"].ColumnName = "类型";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TestTime"].ColumnName = "时间";
            dt.Columns["Result"].ColumnName = "结果";
            return dt;
        }

        /// <summary>
        /// 获取历史OCV分选数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTOCVSortH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_ocvsort_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayType = x.TrayType == 1 ? "DG复测" : x.TrayType == 2 ? "分选盘" : "OB复测",
                        TrayCode = x.TrayCode,
                        ChannelNo = x.ChannelNo,
                        BatteryCode = x.BatteryCode,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayType"].ColumnName = "类型";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TestTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayType = x.TrayType == 1 ? "DG复测" : x.TrayType == 2 ? "分选盘" : "OB复测",
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayType"].ColumnName = "类型";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TestTime"].ColumnName = "时间";
            dt.Columns["Result"].ColumnName = "结果";
            return dt;
        }
        #endregion
        public bool InserProductionLog(wcs_device_production_log data)
        {
            return Db.Insertable(data).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 获取生产数量
        /// </summary>
        /// <param name="deviceId">设备编号</param>
        /// <param name="result">0全部，1ok ，2ng</param>
        /// <returns></returns>
        public double GetProductionCount(int deviceId, int result = 0)
        {
            var endTime = DateTime.Now;
            var startTime = endTime.AddHours(-1);
            var data = Db.Queryable<wcs_device_production_log>()
              .Where(log => log.DeviceID == deviceId && (log.Result == result || log.Result == 4) && log.OperationTime >= startTime && log.OperationTime < endTime)
              .ToList();
            if (!data.Any())
            {
                return 0;
            }
            return data.Sum(a => a.Count);
        }
        /// <summary>
        /// 获取最近一分钟的PPM
        /// </summary>
        /// <param name="deviceId">设备编号</param>
        /// <param name="result">0全部，1ok ，2ng</param>
        /// <returns></returns>
        public double GetLastMinDevicePPMById(int deviceId, int result = 0)
        {

            var endTime = DateTime.Now;
            var startTime = endTime.AddMinutes(-1);
            var data = Db.Queryable<wcs_device_production_log>()
                 .Where(log => log.DeviceID == deviceId && (result == 0 || log.Result == result) && log.OperationTime >= startTime && log.OperationTime < endTime)
                 .ToList();

            if (!data.Any())
            {
                return 0;
            }
            // 计算 PPM
            var totalCycles = data.Sum(log => log.Count);
            //下面是计算一段时间内的
            var minTime = data.Min(log => log.OperationTime);
            var maxTime = data.Max(log => log.OperationTime);
            var minutesDiff = (maxTime - minTime).TotalMinutes;

            var ppm = minutesDiff > 0 ? totalCycles / minutesDiff : 0;

          

            return totalCycles;// Math.Round(ppm,2);  

        }
        /// <summary>
        /// 清除历史记录(报警记录，生产记录)
        /// </summary>
        public void ClearProductionAndTestAndAlarmH()
        {
            Db.Deleteable<wcs_device_production_log>().Where(x => x.OperationTime < DateTime.Now.AddDays(-10)).ExecuteCommand();
            Db.Deleteable<wcs_alarm_h>().Where(x => x.StartTime < DateTime.Now.AddMonths(-1)).ExecuteCommand();
        }
        /// <summary>
        /// 登录
        /// </summary>
        /// <param name="user"></param>
        /// <returns></returns>
        public bool Login(sys_user user)
        {
            var result = Db.Queryable<sys_user>().Any(x => x.suAccountNum == user.suAccountNum && x.suPwd == user.suPwd);
            return result;
        }
        #region 用户、角色
        /// <summary>
        /// 获取用户信息
        /// </summary>
        /// <returns></returns>
        public List<UserInfo> GetUsers()
        {
            List<UserInfo> users = new List<UserInfo>();

            var list = Db.Queryable<sys_user>()
                .LeftJoin<sys_role>((user, role) => user.suSRID == role.ID)
                .Select((user, role) => new {
                    user,
                    role.srName
                });
            
            list.ForEach(user =>
            {
                users.Add(new UserInfo
                {
                    suAccountNum = user.user.suAccountNum,
                    srName = user.srName,
                    ID = user.user.ID,
                    suBriefIntroduction = user.user.suBriefIntroduction,
                    suName = user.user.suName,
                    suCardNum = user.user.suCardNum

                });
            });
            return users;
        }
        /// <summary>
        /// 获取所有用户
        /// </summary>
        /// <returns></returns>
        public DataTable getUsers()
        {
            return Db.Queryable<sys_user>().ToDataTable();
        }
        /// <summary>
        /// 根据账号获取用户信息
        /// </summary>
        /// <param name="accountNum"></param>
        /// <returns></returns>
        public sys_user GetUser_AccountNum(string accountNum)
        {
            return Db.Queryable<sys_user>().First(x => x.suAccountNum == accountNum);
        }
        public sys_user GetUser_suCardNum(string suCardNum)
        {
            return Db.Queryable<sys_user>().First(x => x.suCardNum == suCardNum);
        }
        public List<string> GetUser_suCardNum(List<string> suCardNum)
        {
            return Db.Queryable<sys_user>().Where(x => suCardNum.Contains(x.suCardNum)).Select(x => x.suCardNum).ToList();
        }

        /// <summary>
        /// 添加用户
        /// </summary>
        /// <param name="user"></param>
        /// <returns></returns>
        public bool AddUser(sys_user user)
        {
            return Db.Insertable(user).ExecuteCommand() > 0;
        }
        public int InsertUser(List<sys_user> user)
        {
            return Db.Insertable(user).ExecuteCommand();
        }
        /// <summary>
        /// 删除用户
        /// </summary>
        /// <param name="accountNum"></param>
        /// <returns></returns>
        public bool DeleteUser(string accountNum)
        {
            var str = accountNum.Split(',');
            if (str.Length > 1)
            {
                int num = 0;
                foreach (var item in str)
                {
                    num += Db.Deleteable<sys_user>().Where(x => x.suAccountNum == item).ExecuteCommand();
                }
                return num == str.Length;
            }
            return Db.Deleteable<sys_user>().Where(x => x.suAccountNum == accountNum).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 更新用户
        /// </summary>
        /// <param name="user"></param>
        /// <returns></returns>
        public bool UpdateUser(sys_user user)
        {
            return Db.Updateable(user).Where(x => x.ID == user.ID).ExecuteCommand() > 0;
        } 
 

        /// <summary>
        /// 获取角色信息
        /// </summary>
        /// <returns></returns>
        public List<sys_role> GetRoles()
        {
            return Db.Queryable<sys_role>().ToList();
        }
        public sys_role GetRole(string name)
        {
            return Db.Queryable<sys_role>().First(x => x.srName == name);
        }
        public sys_role GetRole(int id)
        {
            return Db.Queryable<sys_role>().First(x => x.ID == id);
        }
        /// <summary>
        /// 添加角色
        /// </summary>
        /// <param name="role"></param>
        /// <returns></returns>
        public bool AddRole(sys_role role)
        {
            return Db.Insertable(role).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 删除角色
        /// </summary>
        /// <param name="id"></param>
        /// <returns></returns>
        public bool DeleteRole(int id)
        {
            return Db.Deleteable<sys_role>().Where(x => x.ID == id).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 更新角色
        /// </summary>
        /// <param name="role"></param>
        /// <returns></returns>
        public bool UpdateRole(sys_role role)
        {
            return Db.Updateable(role).Where(x => x.ID == role.ID).ExecuteCommand() > 0;
        }
        #endregion

        #region 组盘机器人
        /// <summary>
        /// 获取组盘数据
        /// </summary>
        /// <param name="TrayType"></param>
        /// <returns></returns>
        public List<wcs_stacking_test> GetStackingTest(int TrayType,int ChannelNo)
        {
            return Db.Queryable<wcs_stacking_test>().Where(x => x.TrayType == TrayType & x.ChannelNo <= ChannelNo).ToList();
        } 
        /// <summary>
        /// 修改单条组盘数据
        /// </summary>
        /// <param name="StackingTest"></param>
        /// <returns></returns>
        public bool UpdateStackTest(wcs_stacking_test StackingTest)
        {
            return Db.Updateable<wcs_stacking_test>()
                .SetColumns(it => new wcs_stacking_test
                {
                    BatteryCode = StackingTest.BatteryCode,
                    TestTime = StackingTest.TestTime,
                    Result = StackingTest.Result,
                    TrayCode = StackingTest.TrayCode
                }).Where(x => x.ChannelNo == StackingTest.ChannelNo & x.TrayType == StackingTest.TrayType).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加单个电芯条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="channel"></param>
        /// <param name="battcode"></param>
        /// <param name="result"></param>
        /// <returns></returns>
        public List<wcs_stacking_test> UpdateStackTest(int type,int channel,string battcode,string result)
        {
            Db.Updateable<wcs_stacking_test>()
               .SetColumns(it => new wcs_stacking_test
               {
                   BatteryCode = battcode,
                   TestTime = DateTime.Now,
                   Result = result,
               })
               .Where(x => x.TrayType == type & x.ChannelNo == channel)
               .ExecuteCommand();
            return Db.Queryable<wcs_stacking_test>().Where(x => x.TrayType == type).ToList();
        }
        /// <summary>
        /// 添加历史组盘记录
        /// </summary>
        /// <param name="StackingTest"></param>
        /// <returns></returns>
        public bool AddSTackH(wcs_stacking_test StackingTest)
        {
            return Db.Insertable<wcs_stacking_h>(new wcs_stacking_h
            {
                BatteryCode=StackingTest.BatteryCode,
                ChannelNo=StackingTest.ChannelNo,
                Result=StackingTest.Result,
                TestTime=StackingTest.TestTime,
                TrayCode=StackingTest.TrayCode,
                TrayType = StackingTest.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除历史组盘记录
        /// </summary>
        /// <returns></returns>
        public bool ClearStackH()
        {
            return Db.Deleteable<wcs_stacking_h>().Where(x => x.TestTime < DateTime.Now.AddMonths(-3)).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除条码
        /// </summary>
        /// <param name="type">托盘1、2</param>
        public List<wcs_stacking_test> ClearSTackTest(int type,int ChannelNo)
        {
            Db.Updateable<wcs_stacking_test>().SetColumns(it => new wcs_stacking_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_stacking_test>().Where(x => x.TrayType == type&x.ChannelNo<= ChannelNo).ToList();
        }
        /// <summary>
        /// 清除电芯条码 添加托盘条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="traycode"></param>
        /// <returns></returns>
        public List<wcs_stacking_test> ClearSTackTest(int type,string traycode,int ChannelNo)
        {
            Db.Updateable<wcs_stacking_test>().SetColumns(it => new wcs_stacking_test
            {
                BatteryCode = "",
                TrayCode = traycode,
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_stacking_test>().Where(x => x.TrayType == type&x.ChannelNo<= ChannelNo).ToList();
        }
        /// <summary>
        /// 清除单个电芯条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="channel"></param>
        /// <param name="count"></param>
        /// <returns></returns>
        public List<wcs_stacking_test> ClearOneStackTest(int type, int channel, int count)
        {
            Db.Updateable<wcs_stacking_test>().SetColumns(it => new wcs_stacking_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.ChannelNo == channel & x.TrayType == type).ExecuteCommand();
            return Db.Queryable<wcs_stacking_test>().Where(x => x.TrayType == type & x.ChannelNo <= count).ToList();
        }
        #endregion
        #region 容量组盘
        /// <summary>
        /// 获取组盘数据
        /// </summary>
        /// <param name="TrayType"></param>
        /// <returns></returns>
        public List<wcs_capacitystacking_test> GetCapaStackingTest(int TrayType, int ChannelNo)
        {
            return Db.Queryable<wcs_capacitystacking_test>().Where(x => x.TrayType == TrayType & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 修改单条组盘数据
        /// </summary>
        /// <param name="StackingTest"></param>
        /// <returns></returns>
        public bool UpdateCapaStackTest(wcs_capacitystacking_test StackingTest)
        {
            return Db.Updateable<wcs_capacitystacking_test>()
                .SetColumns(it => new wcs_capacitystacking_test
                {
                    BatteryCode = StackingTest.BatteryCode,
                    TestTime = StackingTest.TestTime,
                    Result = StackingTest.Result,
                    TrayCode = StackingTest.TrayCode
                }).Where(x => x.ChannelNo == StackingTest.ChannelNo & x.TrayType == StackingTest.TrayType).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加组盘
        /// </summary>
        /// <param name="StackingTest"></param>
        /// <returns></returns>
        public bool AddCapacitystackingTest(wcs_capacitystacking_test StackingTest)
        {
            return Db.Insertable<wcs_capacitystacking_test>(new wcs_capacitystacking_test
            {
                BatteryCode = StackingTest.BatteryCode,
                ChannelNo = StackingTest.ChannelNo,
                Result = StackingTest.Result,
                TestTime = StackingTest.TestTime,
                TrayCode = StackingTest.TrayCode,
                TrayType = StackingTest.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加单个电芯条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="channel"></param>
        /// <param name="battcode"></param>
        /// <param name="result"></param>
        /// <returns></returns>
        public List<wcs_capacitystacking_test> UpdateCapaStackTest(int type, int channel, string battcode, string result)
        {
            Db.Updateable<wcs_capacitystacking_test>()
               .SetColumns(it => new wcs_capacitystacking_test
               {
                   BatteryCode = battcode,
                   TestTime = DateTime.Now,
                   Result = result,
               })
               .Where(x => x.TrayType == type & x.ChannelNo == channel)
               .ExecuteCommand();
            return Db.Queryable<wcs_capacitystacking_test>().Where(x => x.TrayType == type).ToList();
        }
        /// <summary>
        /// 添加历史组盘记录
        /// </summary>
        /// <param name="StackingTest"></param>
        /// <returns></returns>
        public bool AddCapaSTackH(wcs_capacitystacking_test StackingTest)
        {
            return Db.Insertable<wcs_capacitystacking_h>(new wcs_capacitystacking_h
            {
                BatteryCode = StackingTest.BatteryCode,
                ChannelNo = StackingTest.ChannelNo,
                Result = StackingTest.Result,
                TestTime = StackingTest.TestTime,
                TrayCode = StackingTest.TrayCode,
                TrayType = StackingTest.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除历史组盘记录
        /// </summary>
        /// <returns></returns>
        public bool ClearCapaStackH()
        {
            return Db.Deleteable<wcs_capacitystacking_h>().Where(x => x.TestTime < DateTime.Now.AddMonths(-3)).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除条码
        /// </summary>
        /// <param name="type">托盘1、2</param>
        public List<wcs_capacitystacking_test> ClearCapaSTackTest(int type, int ChannelNo)
        {
            Db.Updateable<wcs_capacitystacking_test>().SetColumns(it => new wcs_capacitystacking_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_capacitystacking_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 清除电芯条码 添加托盘条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="traycode"></param>
        /// <returns></returns>
        public List<wcs_capacitystacking_test> ClearCapaSTackTest(int type, string traycode, int ChannelNo)
        {
            Db.Updateable<wcs_capacitystacking_test>().SetColumns(it => new wcs_capacitystacking_test
            {
                BatteryCode = "",
                TrayCode = traycode,
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_capacitystacking_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 清除单个电芯条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="channel"></param>
        /// <param name="count"></param>
        /// <returns></returns>
        public List<wcs_capacitystacking_test> ClearOneCapaStackTest(int type, int channel, int count)
        {
            Db.Updateable<wcs_capacitystacking_test>().SetColumns(it => new wcs_capacitystacking_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.ChannelNo == channel & x.TrayType == type).ExecuteCommand();
            return Db.Queryable<wcs_capacitystacking_test>().Where(x => x.TrayType == type & x.ChannelNo <= count).ToList();
        }

        #endregion

        #region 拆盘机器人
        /// <summary>
        /// 获取拆盘数据
        /// </summary>
        /// <param name="TrayType"></param>
        /// <returns></returns>
        public List<wcs_break_test> GetBreakTest(int TrayType, int ChannelNo)
        {
            return Db.Queryable<wcs_break_test>().Where(x => x.TrayType == TrayType & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加单条数据
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddBreakTest(wcs_break_test BreakTest)
        {
            return Db.Updateable<wcs_break_test>()
                .SetColumns(it => new wcs_break_test
                {
                    BatteryCode = BreakTest.BatteryCode,
                    TestTime = BreakTest.TestTime,
                    Result = BreakTest.Result,
                    TrayCode = BreakTest.TrayCode
                }).Where(x => x.ChannelNo == BreakTest.ChannelNo & x.TrayType == BreakTest.TrayType).ExecuteCommand() > 0; 
        }   
        /// <summary>
        /// 添加历史拆盘记录
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddBreakH(wcs_break_test BreakTest)
        {
            return Db.Insertable<wcs_break_h>(new wcs_break_h
            {
                BatteryCode = BreakTest.BatteryCode,
                ChannelNo = BreakTest.ChannelNo,
                Result = BreakTest.Result,
                TestTime = BreakTest.TestTime,
                TrayCode = BreakTest.TrayCode,
                TrayType = BreakTest.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除历史拆盘记录
        /// </summary>
        /// <returns></returns>
        public bool ClearBreakH()
        {
            return Db.Deleteable<wcs_break_h>().Where(x => x.TestTime < DateTime.Now.AddMonths(-3)).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除托盘数据
        /// </summary>
        /// <param name="type">1：拆1  2：拆2  3：复测</param>
        /// <param name="ChannelNo">通道总数</param>
        /// <returns></returns>
        public List<wcs_break_test> ClearBreakTest(int type, int ChannelNo)
        {
            Db.Updateable<wcs_break_test>().SetColumns(it => new wcs_break_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_break_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加托盘条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="traycode"></param>
        /// <returns></returns>
        public List<wcs_break_test> AddBraekTrayCode(int type, string traycode, int ChannelNo)
        {
            Db.Updateable<wcs_break_test>().SetColumns(it => new wcs_break_test
            { 
                TrayCode = traycode, 
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_break_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        } 
        /// <summary>
        /// 清除单个电芯条码
        /// </summary>
        /// <param name="type"></param> 
        /// <returns></returns>
        public List<wcs_break_test> ClearOneBreakTest(int type, int channel,int count)
        {
            Db.Updateable<wcs_break_test>().SetColumns(it => new wcs_break_test
            {
                BatteryCode="",
                TrayCode="",
                Result = "0",
                TestTime= DateTime.Now
            }).Where(x => x.ChannelNo == channel & x.TrayType == type).ExecuteCommand();
            return Db.Queryable<wcs_break_test>().Where(x => x.TrayType == type & x.ChannelNo <= count).ToList();
        }
        #endregion
        #region 容量拆盘
        /// <summary>
        /// 获取拆盘数据
        /// </summary>
        /// <param name="TrayType"></param>
        /// <returns></returns>
        public List<wcs_capacitybreak_test> GetCapaBreakTest(int TrayType, int ChannelNo)
        {
            return Db.Queryable<wcs_capacitybreak_test>().Where(x => x.TrayType == TrayType & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加单条数据
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddCapaBreakTest(wcs_capacitybreak_test BreakTest)
        {
            return Db.Updateable<wcs_capacitybreak_test>()
                .SetColumns(it => new wcs_capacitybreak_test
                {
                    BatteryCode = BreakTest.BatteryCode,
                    TestTime = BreakTest.TestTime,
                    Result = BreakTest.Result,
                    TrayCode = BreakTest.TrayCode
                }).Where(x => x.ChannelNo == BreakTest.ChannelNo & x.TrayType == BreakTest.TrayType).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加历史拆盘记录
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddCapaBreakH(wcs_capacitybreak_test BreakTest)
        {
            return Db.Insertable<wcs_capacitybreak_h>(new wcs_capacitybreak_h
            {
                BatteryCode = BreakTest.BatteryCode,
                ChannelNo = BreakTest.ChannelNo,
                Result = BreakTest.Result,
                TestTime = BreakTest.TestTime,
                TrayCode = BreakTest.TrayCode,
                TrayType = BreakTest.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除历史拆盘记录
        /// </summary>
        /// <returns></returns>
        public bool ClearCapaBreakH()
        {
            return Db.Deleteable<wcs_capacitybreak_h>().Where(x => x.TestTime < DateTime.Now.AddMonths(-3)).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除托盘数据
        /// </summary>
        /// <param name="type">1：拆1  2：拆2  3：复测</param>
        /// <param name="ChannelNo">通道总数</param>
        /// <returns></returns>
        public List<wcs_capacitybreak_test> ClearCapaBreakTest(int type, int ChannelNo)
        {
            Db.Updateable<wcs_capacitybreak_test>().SetColumns(it => new wcs_capacitybreak_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_capacitybreak_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加托盘条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="traycode"></param>
        /// <returns></returns>
        public List<wcs_capacitybreak_test> AddCapaBraekTrayCode(int type, string traycode, int ChannelNo)
        {
            Db.Updateable<wcs_capacitybreak_test>().SetColumns(it => new wcs_capacitybreak_test
            {
                TrayCode = traycode,
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_capacitybreak_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 清除单个电芯条码
        /// </summary>
        /// <param name="type"></param> 
        /// <returns></returns>
        public List<wcs_capacitybreak_test> ClearOneCapaBreakTest(int type, int channel, int count)
        {
            Db.Updateable<wcs_capacitybreak_test>().SetColumns(it => new wcs_capacitybreak_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.ChannelNo == channel & x.TrayType == type).ExecuteCommand();
            return Db.Queryable<wcs_capacitybreak_test>().Where(x => x.TrayType == type & x.ChannelNo <= count).ToList();
        }

        #endregion

        #region 容量分选

        /// <summary>
        /// 获取分选数据
        /// </summary>
        /// <param name="TrayType"></param>
        /// <returns></returns>
        public List<wcs_sort_test> GetSortTest(int TrayType, int ChannelNo)
        {
            return Db.Queryable<wcs_sort_test>().Where(x => x.TrayType == TrayType & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加单条数据
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddSortTest(wcs_sort_test BreakTest)
        {
            return Db.Updateable<wcs_sort_test>()
                .SetColumns(it => new wcs_sort_test
                {
                    BatteryCode = BreakTest.BatteryCode,
                    TestTime = BreakTest.TestTime,
                    Result = BreakTest.Result,
                    TrayCode = BreakTest.TrayCode
                }).Where(x => x.ChannelNo == BreakTest.ChannelNo & x.TrayType == BreakTest.TrayType).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加历史记录
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddSortH(wcs_sort_test BreakTest)
        {
            return Db.Insertable<wcs_sort_h>(new wcs_sort_h
            {
                BatteryCode = BreakTest.BatteryCode,
                ChannelNo = BreakTest.ChannelNo,
                Result = BreakTest.Result,
                TestTime = BreakTest.TestTime,
                TrayCode = BreakTest.TrayCode,
                TrayType = BreakTest.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除历史记录
        /// </summary>
        /// <returns></returns>
        public bool ClearSortH()
        {
            return Db.Deleteable<wcs_sort_h>().Where(x => x.TestTime < DateTime.Now.AddMonths(-3)).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除托盘数据
        /// </summary>
        /// <param name="type">1：拆1  2：拆2  3：复测</param>
        /// <param name="ChannelNo">通道总数</param>
        /// <returns></returns>
        public List<wcs_sort_test> ClearSortTest(int type, int ChannelNo)
        {
            Db.Updateable<wcs_sort_test>().SetColumns(it => new wcs_sort_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_sort_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加托盘条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="traycode"></param>
        /// <returns></returns>
        public List<wcs_sort_test> AddSortTrayCode(int type, string traycode, int ChannelNo)
        {
            Db.Updateable<wcs_sort_test>().SetColumns(it => new wcs_sort_test
            {
                TrayCode = traycode,
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_sort_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 清除单个电芯条码
        /// </summary>
        /// <param name="type"></param> 
        /// <returns></returns>
        public List<wcs_sort_test> ClearOneSortTest(int type, int channel, int count)
        {
            Db.Updateable<wcs_sort_test>().SetColumns(it => new wcs_sort_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.ChannelNo == channel & x.TrayType == type).ExecuteCommand();
            return Db.Queryable<wcs_sort_test>().Where(x => x.TrayType == type & x.ChannelNo <= count).ToList();
        }


        #endregion
        #region OCV分选
        /// <summary>
        /// 获取分选数据
        /// </summary>
        /// <param name="TrayType"></param>
        /// <returns></returns>
        public List<wcs_ocvsort_test> GetOCVSortTest(int TrayType, int ChannelNo)
        {
            return Db.Queryable<wcs_ocvsort_test>().Where(x => x.TrayType == TrayType & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加单条数据
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddOCVSortTest(wcs_ocvsort_test BreakTest)
        {
            return Db.Updateable<wcs_ocvsort_test>()
                .SetColumns(it => new wcs_ocvsort_test
                {
                    BatteryCode = BreakTest.BatteryCode,
                    TestTime = BreakTest.TestTime,
                    Result = BreakTest.Result,
                    TrayCode = BreakTest.TrayCode
                }).Where(x => x.ChannelNo == BreakTest.ChannelNo & x.TrayType == BreakTest.TrayType).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加历史记录
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddOCVSortH(wcs_ocvsort_test BreakTest)
        {
            return Db.Insertable<wcs_ocvsort_h>(new wcs_ocvsort_h
            {
                BatteryCode = BreakTest.BatteryCode,
                ChannelNo = BreakTest.ChannelNo,
                Result = BreakTest.Result,
                TestTime = BreakTest.TestTime,
                TrayCode = BreakTest.TrayCode,
                TrayType = BreakTest.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除历史记录
        /// </summary>
        /// <returns></returns>
        public bool ClearOCVSortH()
        {
            return Db.Deleteable<wcs_ocvsort_h>().Where(x => x.TestTime < DateTime.Now.AddMonths(-3)).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除托盘数据
        /// </summary>
        /// <param name="type">1：拆1  2：拆2  3：复测</param>
        /// <param name="ChannelNo">通道总数</param>
        /// <returns></returns>
        public List<wcs_ocvsort_test> ClearOCVSortTest(int type, int ChannelNo)
        {
            Db.Updateable<wcs_ocvsort_test>().SetColumns(it => new wcs_ocvsort_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_ocvsort_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加托盘条码
        /// </summary>
        /// <param name="type"></param>
        /// <param name="traycode"></param>
        /// <returns></returns>
        public List<wcs_ocvsort_test> AddOCVSortTrayCode(int type, string traycode, int ChannelNo)
        {
            Db.Updateable<wcs_ocvsort_test>().SetColumns(it => new wcs_ocvsort_test
            {
                TrayCode = traycode,
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_ocvsort_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 清除单个电芯条码
        /// </summary>
        /// <param name="type"></param> 
        /// <returns></returns>
        public List<wcs_ocvsort_test> ClearOneOCVSortTest(int type, int channel, int count)
        {
            Db.Updateable<wcs_ocvsort_test>().SetColumns(it => new wcs_ocvsort_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.ChannelNo == channel & x.TrayType == type).ExecuteCommand();
            return Db.Queryable<wcs_ocvsort_test>().Where(x => x.TrayType == type & x.ChannelNo <= count).ToList();
        }
        #endregion
        #region 面扫
        public List<wcs_fullscan_data> GetFullscanData()
        {
            return Db.Queryable<wcs_fullscan_data>().ToList();
        }
        public DataTable GetFullscanDataH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_fullscan_data_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.UpdateTime > s & x.UpdateTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.Id,
                        IsSelected = false,
                        x.TrayCode,
                        x.ChannelNo,
                        x.BatteryCode,
                        x.FullsacnBtCode,
                        x.UpdateTime,
                        x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "Mes获取电芯编码";
                    dt.Columns["FullsacnBtCode"].ColumnName = "面扫电芯编码";
                    dt.Columns["UpdateTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.UpdateTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.UpdateTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.Id,
                IsSelected = false,
                x.TrayCode,
                x.ChannelNo,
                x.BatteryCode,
                x.FullsacnBtCode,
                x.UpdateTime,
                x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "Mes获取电芯编码";
            dt.Columns["FullsacnBtCode"].ColumnName = "面扫电芯编码";
            dt.Columns["UpdateTime"].ColumnName = "时间";
            dt.Columns["Result"].ColumnName = "结果";
            return dt;
        }
        public bool UpdateFullscanData(List<wcs_fullscan_data> data)
        {
            var add = Db.Storageable(data)
                .WhereColumns(a => new { a.ChannelNo })
                .ExecuteCommand() > 0;

            return add;
        }
        public bool AddFullscanData_H(List<wcs_fullscan_data> data)
        {
            //插入到历史表
            return Db.Insertable(
               data.Select(a => new wcs_fullscan_data_h()
               {
                   BatteryCode = a.BatteryCode,
                   ChannelNo = a.ChannelNo,
                   FullsacnBtCode = a.FullsacnBtCode,
                   Result = a.Result,
                   TrayCode = a.TrayCode,
                   UpdateTime = a.UpdateTime
               }).ToList()).ExecuteCommand() > 0;
        }
        #endregion
        #region 自动OCV
        /// <summary>
        /// 获取OCV测试数据
        /// </summary>
        /// <param name="ChannelCount"></param>
        /// <returns></returns>
        public ObservableCollection<wcs_autoocv_test> GetOcvTest(int ChannelCount)
        {
            return new ObservableCollection<wcs_autoocv_test>(Db.Queryable<wcs_autoocv_test>().Where(x => x.ChannelNo <= ChannelCount).ToList());
        }
        /// <summary>
        /// 获取OCV通道NG历史数据
        /// </summary>
        /// <param name="ChannelCount"></param>
        /// <returns></returns>
        public List<wcs_autoocv_test_h> GetOcvTestNgH(DateTime time)
        {
            return Db.Queryable<wcs_autoocv_test_h>().Where(x => x.TestTime > time).ToList();
        }
        /// <summary>
        /// 添加托盘，电芯条码
        /// </summary>
        /// <param name="ocvdata"></param>
        /// <returns></returns>
        public ObservableCollection<wcs_autoocv_test> AddOCVBattCodes(ObservableCollection<wcs_autoocv_test> ocvdata)
        {
            foreach (var item in ocvdata)
            {
                Db.Updateable<wcs_autoocv_test>().SetColumns(it => new wcs_autoocv_test
                {
                    BatteryCode = item.BatteryCode,
                    TrayCode = item.TrayCode,
                    Result = item.Result,
                    Operation = item.Operation,
                    Voltage = item.Voltage,
                    Resistance = item.Resistance,
                    CellTemperature = item.CellTemperature,
                    EnvTemperature = item.EnvTemperature,
                    NegativePoleV = item.NegativePoleV,
                    PositivePoleV = item.PositivePoleV,
                }).Where(x => x.ChannelNo == item.ChannelNo).ExecuteCommand();
            }
            return new ObservableCollection<wcs_autoocv_test>(Db.Queryable<wcs_autoocv_test>().Where(x => x.ChannelNo <= ocvdata.Count).ToList());
        }
        /// <summary>
        /// 添加历史测试记录
        /// </summary>
        /// <param name="ocvdata"></param>
        public void AddOCVTestH(ObservableCollection<wcs_autoocv_test> ocvdata)
        {
            foreach (var item in ocvdata)
            {
                Db.Insertable<wcs_autoocv_test_h>(new wcs_autoocv_test_h
                {
                    TrayCode = item.TrayCode,
                    BatteryCode = item.BatteryCode,
                    Result = item.Result,
                    ChannelNo = item.ChannelNo,
                    Voltage = item.Voltage,
                    Resistance = item.Resistance,
                    CellTemperature = item.CellTemperature,
                    EnvTemperature = item.EnvTemperature,
                    NegativePoleV = item.NegativePoleV,
                    PositivePoleV = item.PositivePoleV,
                    TestTime = item.TestTime,
                    Operation = item.Operation,
                }).ExecuteCommand();
            }
        }

        /// <summary>
        /// 添加测试记录
        /// </summary>
        /// <param name="ocvdata"></param>
        public void AddOCVTest(wcs_autoocv_test item)
        {
            Db.Insertable<wcs_autoocv_test>(item).ExecuteCommand();
        }

        /// <summary>
        /// 添加测试记录
        /// </summary>
        /// <param name="ocvdata"></param>
        public void AddOCVMaster(wcs_autoocv_master item)
        {
            Db.Insertable<wcs_autoocv_master>(item).ExecuteCommand();
        }
        /// <summary>
        /// 添加测试记录
        /// </summary>
        /// <param name="ocvdata"></param>
        public void AddOCVClear(wcs_autoocv_clear item)
        {
            Db.Insertable<wcs_autoocv_clear>(item).ExecuteCommand();
        }
        /// <summary>
        /// 查询今日OCV测试数据
        /// </summary>
        /// <returns></returns>
        public List<wcs_autoocv_test_h> GetOCVTestH()
        {
            DateTime now = DateTime.Now;
            DateTime oneSecondAgo = now.Date;

            return Db.Queryable<wcs_autoocv_test_h>()
                     .Where(x => x.TestTime >= oneSecondAgo && x.TestTime <= now)
                     .ToList();
        }
        /// <summary>
        /// 获取昨日OCV测试数据
        /// </summary>
        /// <returns></returns>
        public int GetOCVTestHLastDay()
        {
            DateTime now = DateTime.Now;
            DateTime oneSecondAgo = now.AddDays(-1);
            oneSecondAgo = now.Date;
            var lastDate = now.AddDays(-1).Date;
            return Db.Queryable<wcs_autoocv_test_h>()
                     .Where(x => x.TestTime >= lastDate && x.TestTime <= oneSecondAgo)
                     .ToList().Count;
        }
        /// <summary>
        /// 清除历史测试记录
        /// </summary>
        /// <returns></returns>
        public bool ClearOCVH()
        {
            return Db.Deleteable<wcs_autoocv_test_h>().Where(x => x.TestTime < DateTime.Now.AddMonths(-3)).ExecuteCommand() > 0;
        }
        #region DeviceData
        /// <summary>
        /// 获取OCV历史测试数据
        /// </summary>
        /// <param name="traycode"></param>
        /// <param name="batterycode"></param>
        /// <param name="startTime"></param>
        /// <param name="endTime"></param>
        /// <returns></returns>
        public DataTable GetDTAutoOcvTestH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_autoocv_test_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayCode = x.TrayCode,
                        BatteryCode = x.BatteryCode,
                        ChannelNo = x.ChannelNo,
                        Voltage = x.Voltage,
                        Resistance = x.Resistance,
                        NegativePoleV = x.NegativePoleV,
                        PositivePoleV = x.PositivePoleV,
                        CellTemperature = x.CellTemperature,
                        EnvTemperature = x.EnvTemperature,
                        TestTime = x.TestTime,
                        x.Operation,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["Voltage"].ColumnName = "极柱电压";
                    dt.Columns["Resistance"].ColumnName = "电阻";
                    dt.Columns["NegativePoleV"].ColumnName = "负极壳电压";
                    dt.Columns["PositivePoleV"].ColumnName = "正极壳电压";
                    dt.Columns["CellTemperature"].ColumnName = "电池温度";
                    dt.Columns["EnvTemperature"].ColumnName = "环境温度";
                    dt.Columns["TestTime"].ColumnName = "测试时间";
                    dt.Columns["Operation"].ColumnName = "工序";
                    dt.Columns["Result"].ColumnName = "测试结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayCode = x.TrayCode,
                BatteryCode = x.BatteryCode,
                ChannelNo = x.ChannelNo,
                Voltage = x.Voltage,
                Resistance = x.Resistance,
                NegativePoleV = x.NegativePoleV,
                PositivePoleV = x.PositivePoleV,
                CellTemperature = x.CellTemperature,
                EnvTemperature = x.EnvTemperature,
                TestTime = x.TestTime,
                x.Operation,
                Result = x.Result,
            }).ToDataTable();

            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["Voltage"].ColumnName = "极柱电压";
            dt.Columns["Resistance"].ColumnName = "电阻";
            dt.Columns["NegativePoleV"].ColumnName = "负极壳电压";
            dt.Columns["PositivePoleV"].ColumnName = "正极壳电压";
            dt.Columns["CellTemperature"].ColumnName = "电池温度";
            dt.Columns["EnvTemperature"].ColumnName = "环境温度";
            dt.Columns["TestTime"].ColumnName = "测试时间";
            dt.Columns["Operation"].ColumnName = "工序";
            dt.Columns["Result"].ColumnName = "测试结果";
            return dt;
        }

        /// <summary>
        /// 获取历史校准数据
        /// </summary>
        /// <param name="startTime"></param>
        /// <param name="endTime"></param>
        /// <returns></returns>
        public DataTable GetDTAutoOcvMasterH(string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_autoocv_master_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        ChannelNo = x.ChannelNo,
                        NormValue = x.NormValue,
                        TestValue = x.TestValue,
                        ErrorSet = x.ErrorSet,
                        AllowErrorSet = x.AllowErrorSet,
                        Result = x.Result,
                        TestTime = x.TestTime,
                        OffSet = x.OffSet
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["NormValue"].ColumnName = "标准值";
                    dt.Columns["TestValue"].ColumnName = "测量值";
                    dt.Columns["ErrorSet"].ColumnName = "实际误差";
                    dt.Columns["AllowErrorSet"].ColumnName = "允许误差";
                    dt.Columns["Result"].ColumnName = "测量结果";
                    dt.Columns["TestTime"].ColumnName = "测试时间";
                    dt.Columns["OffSet"].ColumnName = "补偿值";

                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                ChannelNo = x.ChannelNo,
                NormValue = x.NormValue,
                TestValue = x.TestValue,
                ErrorSet = x.ErrorSet,
                AllowErrorSet = x.AllowErrorSet,
                Result = x.Result,
                TestTime = x.TestTime,
                OffSet = x.OffSet
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["NormValue"].ColumnName = "标准值";
            dt.Columns["TestValue"].ColumnName = "测量值";
            dt.Columns["ErrorSet"].ColumnName = "实际误差";
            dt.Columns["AllowErrorSet"].ColumnName = "允许误差";
            dt.Columns["Result"].ColumnName = "测量结果";
            dt.Columns["TestTime"].ColumnName = "测试时间";
            dt.Columns["OffSet"].ColumnName = "补偿值";
            return dt;
        }

        /// <summary>
        /// 获取历史清零数据
        /// </summary>
        /// <param name="startTime"></param>
        /// <param name="endTime"></param>
        /// <returns></returns>
        public DataTable GetDTAutoOcvClearH(string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_autoocv_clear_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        ChannelNo = x.ChannelNo,
                        NormValue = x.NormValue,
                        TestValue = x.TestValue,
                        Result = x.Result,
                        MeanValue = x.MeanValue,
                        TestTime = x.TestTime

                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["NormValue"].ColumnName = "标准值";
                    dt.Columns["TestValue"].ColumnName = "测量值";
                    dt.Columns["Result"].ColumnName = "测量结果";
                    dt.Columns["MeanValue"].ColumnName = "均值";
                    dt.Columns["TestTime"].ColumnName = "测试时间";

                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                ChannelNo = x.ChannelNo,
                NormValue = x.NormValue,
                TestValue = x.TestValue,
                Result = x.Result,
                MeanValue = x.MeanValue,
                TestTime = x.TestTime,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["NormValue"].ColumnName = "标准值";
            dt.Columns["TestValue"].ColumnName = "测量值";
            dt.Columns["Result"].ColumnName = "测量结果";
            dt.Columns["MeanValue"].ColumnName = "均值";
            dt.Columns["TestTime"].ColumnName = "测试时间";
            return dt;
        }
        /// <summary>
        /// 获取OCV历史测试数据
        /// </summary>
        /// <param name="traycode"></param>
        /// <param name="batterycode"></param>
        /// <param name="startTime"></param>
        /// <param name="endTime"></param>
        /// <returns></returns>
        public DataTable GetDTAutoOcvTestMSAH(string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_autoocv_msatest_h>();
            DataTable dt = new DataTable(); 
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayCode = x.TrayCode,
                        BatteryCode = x.BatteryCode,
                        ChannelNo = x.ChannelNo,
                        Voltage = x.Voltage,
                        Resistance = x.Resistance,
                        NegativePoleV = x.NegativePoleV,
                        PositivePoleV = x.PositivePoleV,
                        CellTemperature = x.CellTemperature,
                        EnvTemperature = x.EnvTemperature,
                        TestTime = x.TestTime, 
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["Voltage"].ColumnName = "极柱电压";
                    dt.Columns["Resistance"].ColumnName = "电阻";
                    dt.Columns["NegativePoleV"].ColumnName = "负极壳电压";
                    dt.Columns["PositivePoleV"].ColumnName = "正极壳电压";
                    dt.Columns["CellTemperature"].ColumnName = "电池温度";
                    dt.Columns["EnvTemperature"].ColumnName = "环境温度";
                    dt.Columns["TestTime"].ColumnName = "测试时间"; 
                    dt.Columns["Result"].ColumnName = "测试结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayCode = x.TrayCode,
                BatteryCode = x.BatteryCode,
                ChannelNo = x.ChannelNo,
                Voltage = x.Voltage,
                Resistance = x.Resistance,
                NegativePoleV = x.NegativePoleV,
                PositivePoleV = x.PositivePoleV,
                CellTemperature = x.CellTemperature,
                EnvTemperature = x.EnvTemperature,
                TestTime = x.TestTime, 
                Result = x.Result,
            }).ToDataTable();

            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["Voltage"].ColumnName = "极柱电压";
            dt.Columns["Resistance"].ColumnName = "电阻";
            dt.Columns["NegativePoleV"].ColumnName = "负极壳电压";
            dt.Columns["PositivePoleV"].ColumnName = "正极壳电压";
            dt.Columns["CellTemperature"].ColumnName = "电池温度";
            dt.Columns["EnvTemperature"].ColumnName = "环境温度";
            dt.Columns["TestTime"].ColumnName = "测试时间"; 
            dt.Columns["Result"].ColumnName = "测试结果";
            return dt;
        }
        #endregion
        /// <summary>
        /// 清空测试数据
        /// </summary>
        /// <param name="ChannelCount"></param>
        /// <returns></returns>
        public ObservableCollection<wcs_autoocv_test> ClearOcvTest(int ChannelCount)
        {
            Db.Updateable<wcs_autoocv_test>().SetColumns(it => new wcs_autoocv_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "",
                TestTime = DateTime.Now,
                CellTemperature = 0,
                EnvTemperature = 0,
                NegativePoleV = 0,
                PositivePoleV = 0,
                Resistance = 0,
                Voltage = 0
            }).Where(x => x.ChannelNo <= ChannelCount).ExecuteCommand();
            return new ObservableCollection<wcs_autoocv_test>(Db.Queryable<wcs_autoocv_test>().Where(x => x.ChannelNo <= ChannelCount).ToList());
        }

        public ObservableCollection<wcs_autoocv_master> ClearMasterTest(int ChannelCount)
        {
            Db.Updateable<wcs_autoocv_master>().SetColumns(it => new wcs_autoocv_master
            {
                TestValue = 0f,
                ErrorSet = 0f,
                Result = "",
                TestTime = DateTime.Now
            }).Where(x => x.ChannelNo <= ChannelCount).ExecuteCommand();
            return new ObservableCollection<wcs_autoocv_master>(Db.Queryable<wcs_autoocv_master>().Where(x => x.ChannelNo <= ChannelCount).ToList());
        }
        /// <summary>
        /// 保存单个电芯数据到本地数据库
        /// </summary>
        /// <param name="batt"></param>
        /// <returns></returns>
        public bool UpdateBatt(wcs_autoocv_test batt)
        {
            return Db.Updateable<wcs_autoocv_test>(batt).Where(x => x.ID == batt.ID).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加MSA历史测试记录
        /// </summary>
        /// <param name="ocvdata"></param>
        public void AddOCVMSATestH(ObservableCollection<wcs_autoocv_test> ocvdata)
        {
            foreach (var item in ocvdata)
            {
                Db.Insertable<wcs_autoocv_msatest_h>(new wcs_autoocv_msatest_h
                {
                    TrayCode = item.TrayCode,
                    BatteryCode = item.BatteryCode,
                    Result = item.Result,
                    ChannelNo = item.ChannelNo,
                    Voltage = item.Voltage,
                    Resistance = item.Resistance,
                    CellTemperature = item.CellTemperature,
                    EnvTemperature = item.EnvTemperature,
                    NegativePoleV = item.NegativePoleV,
                    PositivePoleV = item.PositivePoleV,
                    TestTime = item.TestTime,
                }).ExecuteCommand();
            }
        }
        #region 校准
        /// <summary>
        /// 获取OCV校准数据
        /// </summary> 
        /// <returns></returns>
        public ObservableCollection<wcs_autoocv_master> GetOcvMaster(int channel)
        {
            return new ObservableCollection<wcs_autoocv_master>(Db.Queryable<wcs_autoocv_master>().Where(x=>x.ChannelNo <= channel).ToList());
        }
        /// <summary>
        /// 保存校准数据
        /// </summary>
        /// <param name="cleardata"></param>
        public void UpdateMasterData(ObservableCollection<wcs_autoocv_master> masterdata)
        {
            foreach (var item in masterdata)
            {
                Db.Updateable<wcs_autoocv_master>().SetColumns(it => new wcs_autoocv_master
                {
                    TestValue = item.TestValue,
                    ErrorSet = item.ErrorSet,
                    OffSet = item.OffSet,
                    Result = item.Result,
                    TestTime = item.TestTime,
                }).Where(x => x.ID == item.ID).ExecuteCommand();
            }
        }
        /// <summary>
        /// 添加历史校准记录
        /// </summary>
        /// <param name="ocvdata"></param>
        public void AddOCVMasterH(ObservableCollection<wcs_autoocv_master> masterdata)
        {
            foreach (var item in masterdata)
            {
                Db.Insertable<wcs_autoocv_master_h>(new wcs_autoocv_master_h
                {
                    ChannelNo = item.ChannelNo,
                    NormValue = item.NormValue,
                    TestValue = item.TestValue,
                    ErrorSet = item.ErrorSet,
                    AllowErrorSet = item.AllowErrorSet,
                    Result = item.Result,
                    TestTime = item.TestTime,
                    OffSet = item.OffSet
                }).ExecuteCommand();
            }
        }
        /// <summary>
        /// 写入校准允许差值
        /// </summary>
        /// <param name="allowError"></param>
        public void AddMasterAllowErrorSet(float allowError)
        {
            Db.Updateable<wcs_autoocv_master>().SetColumns(it => new wcs_autoocv_master
            {
                AllowErrorSet = allowError
            }).Where(x => x.ChannelNo > 0).ExecuteCommand();
        }
        #endregion
        #region 清零
        /// <summary>
        /// 获取OCV清零数据
        /// </summary> 
        /// <returns></returns>
        public ObservableCollection<wcs_autoocv_clear> GetOcvClear(int channel)
        {
            return new ObservableCollection<wcs_autoocv_clear>(Db.Queryable<wcs_autoocv_clear>().Where(x => x.ChannelNo <= channel).ToList());
        }
        /// <summary>
        /// 保存清零数据
        /// </summary>
        /// <param name="cleardata"></param>
        public void UpdateClearData(ObservableCollection<wcs_autoocv_clear> cleardata)
        {
            foreach (var item in cleardata)
            {
                Db.Updateable<wcs_autoocv_clear>().SetColumns(it => new wcs_autoocv_clear
                {
                    TestValue = item.TestValue,
                    MeanValue = item.MeanValue,
                    Result = item.Result,
                    TestTime = item.TestTime,
                }).Where(x => x.ID == item.ID).ExecuteCommand();
            }
        }
        /// <summary>
        /// 添加历史清零记录
        /// </summary>
        /// <param name="ocvdata"></param>
        public void AddOCVClearH(ObservableCollection<wcs_autoocv_clear> masterdata)
        {
            foreach (var item in masterdata)
            {
                Db.Insertable<wcs_autoocv_clear_h>(new wcs_autoocv_clear_h
                {
                    ChannelNo = item.ChannelNo,
                    NormValue = item.NormValue,
                    TestValue = item.TestValue,
                    Result = item.Result,
                    MeanValue = item.MeanValue,
                    TestTime = item.TestTime,
                }).ExecuteCommand();
            }
        }
        /// <summary>
        /// 写入清零标准值
        /// </summary>
        /// <param name="allowError"></param>
        public void AddClearNormValue(float normValue)
        {
            Db.Updateable<wcs_autoocv_clear>().SetColumns(it => new wcs_autoocv_clear
            {
                NormValue = normValue
            }).Where(x => x.ChannelNo > 0).ExecuteCommand();
        }

        #endregion

        #endregion
        #region 插拔钉加解拘 
        /// <summary>
        /// 获取数据
        /// </summary>
        /// <param name="TrayType"></param>
        /// <returns></returns>
        public List<wcs_pnnailalrestrict_test> GetPNNailALRestrictTest(int TrayType, int ChannelNo)
        {
            return Db.Queryable<wcs_pnnailalrestrict_test>().Where(x => x.TrayType == TrayType & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 添加单条数据
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        public bool AddPNNailALRestrictTest(wcs_pnnailalrestrict_test data)
        {
            return Db.Updateable<wcs_pnnailalrestrict_test>()
                .SetColumns(it => new wcs_pnnailalrestrict_test
                {
                    BatteryCode = data.BatteryCode,
                    TestTime = data.TestTime,
                    Result = data.Result,
                    TrayCode = data.TrayCode
                }).Where(x => x.ChannelNo == data.ChannelNo & x.TrayType == data.TrayType).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 添加历史记录
        /// </summary>
        /// <param name="BreakTest"></param>
        /// <returns></returns>
        public bool AddPNNailALRestrictH(wcs_pnnailalrestrict_test data)
        {
            return Db.Insertable<wcs_pnnailalrestrict_test_h>(new wcs_pnnailalrestrict_test_h
            {
                BatteryCode = data.BatteryCode,
                ChannelNo = data.ChannelNo,
                Result = data.Result,
                TestTime = data.TestTime,
                TrayCode = data.TrayCode,
                TrayType = data.TrayType
            }).ExecuteCommand() > 0;
        }
        /// <summary>
        /// 清除托盘数据
        /// </summary>
        /// <param name="type"></param>
        /// <param name="ChannelNo">通道总数</param>
        /// <returns></returns>
        public List<wcs_pnnailalrestrict_test> ClearPNNailALRestrictTest(int type, int ChannelNo)
        {
            Db.Updateable<wcs_pnnailalrestrict_test>().SetColumns(it => new wcs_pnnailalrestrict_test
            {
                BatteryCode = "",
                TrayCode = "",
                Result = "0",
                TestTime = DateTime.Now
            }).Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ExecuteCommand();
            return Db.Queryable<wcs_pnnailalrestrict_test>().Where(x => x.TrayType == type & x.ChannelNo <= ChannelNo).ToList();
        }
        /// <summary>
        /// 获取历史插拔钉加解拘数据
        /// </summary>
        /// <returns></returns>
        public DataTable GetDTPNNailALRestrictH(string traycode, string batterycode, string startTime, string endTime)
        {
            var list = Db.Queryable<wcs_pnnailalrestrict_test_h>();
            DataTable dt = new DataTable();
            if (!string.IsNullOrEmpty(traycode))
            {
                list = list.Where(x => x.TrayCode.Contains(traycode));
            }
            if (!string.IsNullOrEmpty(batterycode))
            {
                list = list.Where(x => x.BatteryCode.Contains(batterycode));
            }
            if (!string.IsNullOrEmpty(startTime))
            {
                var s = DateTime.Parse(startTime);
                if (startTime == endTime)
                {
                    list = list.Where(x => x.TestTime > s & x.TestTime < s.AddDays(1));
                    dt = list.Select(x => new
                    {
                        ID = x.ID,
                        IsSelected = false,
                        TrayType = x.TrayType == 1 ? "插钉" : x.TrayType == 2 ? "拔钉": x.TrayType == 3 ?"加拘" : "解拘",
                        TrayCode = x.TrayCode,
                        ChannelNo = x.ChannelNo,
                        BatteryCode = x.BatteryCode,
                        TestTime = x.TestTime,
                        Result = x.Result,
                    }).ToDataTable();
                    dt.Columns["ID"].ColumnName = "ID";
                    dt.Columns["IsSelected"].ColumnName = "IsSelected";
                    dt.Columns["TrayType"].ColumnName = "类型";
                    dt.Columns["TrayCode"].ColumnName = "托盘条码";
                    dt.Columns["BatteryCode"].ColumnName = "电芯编码";
                    dt.Columns["ChannelNo"].ColumnName = "通道号";
                    dt.Columns["TestTime"].ColumnName = "时间";
                    dt.Columns["Result"].ColumnName = "结果";
                    return dt;
                }
                list = list.Where(x => x.TestTime >= s);
            }
            if (!string.IsNullOrEmpty(endTime))
            {
                var s = DateTime.Parse(endTime);
                list = list.Where(x => x.TestTime <= s);
            }
            dt = list.Select(x => new
            {
                ID = x.ID,
                IsSelected = false,
                TrayType = x.TrayType == 1 ? "插钉" : x.TrayType == 2 ? "拔钉" : x.TrayType == 3 ? "加拘" : "解拘",
                TrayCode = x.TrayCode,
                ChannelNo = x.ChannelNo,
                BatteryCode = x.BatteryCode,
                TestTime = x.TestTime,
                Result = x.Result,
            }).ToDataTable();
            dt.Columns["ID"].ColumnName = "ID";
            dt.Columns["IsSelected"].ColumnName = "IsSelected";
            dt.Columns["TrayType"].ColumnName = "类型";
            dt.Columns["TrayCode"].ColumnName = "托盘条码";
            dt.Columns["BatteryCode"].ColumnName = "电芯编码";
            dt.Columns["ChannelNo"].ColumnName = "通道号";
            dt.Columns["TestTime"].ColumnName = "测试时间";
            dt.Columns["Result"].ColumnName = "结果";
            return dt;
        }
        #endregion

        public IList GetListByType(Type type)
        {
            return Db.QueryableByObject(type).ToList() as IList;
        }

        public int DeletaAndInster(Type type, IList entityes)
        {
            var _db = Db;
            _db.BeginTran();
            _db.Deleteable<object>().AS(type.Name).Where("1=1").ExecuteCommand();
            int insert = entityes.Cast<object>().Sum(a => _db.InsertableByObject(a).ExecuteCommand());
            _db.CommitTran();
            return insert;
        }

        public List<sys_catl_user_from> GetCatlUserFroms()
        {
            return Db.Queryable<sys_catl_user_from>().ToList();
        }
        public List<sys_user> GetAllUser()
        {
            return Db.Queryable<sys_user>().ToList();
        }

        #region PLC DB块信号配置（SignalConfig）

        /// <summary>
        /// 查询全部信号配置
        /// </summary>
        public List<SignalConfig> GetSignalConfigs()
        {
            return Db.Queryable<SignalConfig>()
                .OrderBy(c => c.DbNumber).OrderBy(c => c.ByteOffset)
                .ToList();
        }

        /// <summary>
        /// 按设备与方向查询启用的信号配置（事件驱动监控器的数据源）
        /// </summary>
        /// <param name="deviceName">设备标识</param>
        /// <param name="direction">方向：1=PC→PLC，2=PLC→PC（传0查询全部方向）</param>
        public List<SignalConfig> GetSignalConfigs(string deviceName, int direction)
        {
            var query = Db.Queryable<SignalConfig>()
                .Where(c => c.Enabled)
                .WhereIF(!string.IsNullOrWhiteSpace(deviceName), c => c.DeviceName == deviceName)
                .WhereIF(direction == 1 || direction == 2, c => c.Direction == direction)
                .OrderBy(c => c.DbNumber).OrderBy(c => c.ByteOffset);
            return query.ToList();
        }

        /// <summary>
        /// 新增/更新信号配置（存在ID则更新，否则插入）
        /// </summary>
        public bool SaveSignalConfig(SignalConfig config)
        {
            if (config == null) return false;
            return config.ID > 0
                ? Db.Updateable(config).ExecuteCommand() > 0
                : Db.Insertable(config).ExecuteCommand() > 0;
        }

        /// <summary>删除信号配置</summary>
        public bool DeleteSignalConfig(int id)
        {
            return Db.Deleteable<SignalConfig>().Where(c => c.ID == id).ExecuteCommand() > 0;
        }

        #endregion
    }
}
    

