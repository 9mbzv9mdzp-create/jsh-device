
using System;
using System.ComponentModel;
using System.Collections.Generic; 
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using JSH.Device.View.InternalView;
using JSH.Device.View;
namespace JSH.Device.Configs

{
    public abstract class ConfigBase
    {

        [Category("基础设置|界面显示")]
        [DisplayName("标题名称")]
        public string TitleName { get; set; } = "X X X 测 试 系 统";

        [Category("基础设置|界面显示")]
        [DisplayName("设备ID")]
        public int DeviceId { get; set; }
   
        [Category("基础设置|界面显示")]
        [DisplayName("线路名称")]
        public string LineName { get; set; } = "X X X 生产线";
        [Category("基础设置|界面显示")]
        [DisplayName("线路编号")]
        public string LineCode { get; set; } = "LXSSS001";
        [Category("基础设置|界面显示")]
        [DisplayName("设备类型")]
        public string DeviceType { get; set; } = "TSOCV1";
        [Category("基础设置|界面显示")]
        [DisplayName("资源号")]
        public string Resource { get; set; } = "TSOCV1";
        [Category("生产设置|班次")]
        [DisplayName("当前班次 ")]
        [ReadOnly(true)] 
        public Shifts CurrentShift { get; set; }
        [Category("生产设置|班次")]
        [DisplayName("白班交班时间 ")] 
        public TimeSpan DayShift { get; set; } = TimeSpan.Parse( "20:00");
        [Category("生产设置|班次")]
        [DisplayName("晚班交班时间")] 
        public TimeSpan NightShift { get; set; } = TimeSpan.Parse("08:00");

        [Browsable(false)]
        public string DayShiftInsertTime { get; set; }//记录白班的插入时间
        [Browsable(false )] 
        public string NightShiftInsertTime { get; set; }//记录夜班的 插入时间

        /// <summary>
        /// 权限根据页面显示状态进行隔离,
        /// 继承的Config 重写Type，比如这个是OCV专用的Config
        /// <code> 
        ///     //这个属于OCV的Config 
        ///     public override Type ViewType { get => typeof(OCVTestView); } 
        /// </code>
        /// </summary>
        [System.ComponentModel.Browsable(false)]
        public virtual Type ViewType { get;   }
        public void OpenDataTable(Type type)
        {
            Application.Current.Dispatcher.BeginInvoke(new Action(() =>
            {
                Window window = new Window();
                window.Title = $"编辑[{type.Name}]数据";
                window.WindowState = WindowState.Maximized;
                DataTabeView dtv = new DataTabeView(type);
                window.Content = dtv;
                window.ShowDialog();
            }));
        }

    }
    public enum Shifts
    {
        白班,
        夜班
    }
}
