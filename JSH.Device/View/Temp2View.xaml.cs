using JSH.Device.Configs.OCVConfig;
using JSH.Device.Controls;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace JSH.Device.View
{
    /// <summary>
    /// Temp2View.xaml 的交互逻辑
    /// </summary>
    public partial class Temp2View : DeviceControl
    {
        public AgingfurnaceConfig AgingfurnaceConfig { get; set; }
        ObservableCollection<AgingfurnacePlc>  AgingfurnacePlcs { get; set; }
        public Temp2View()
        {
            InitializeComponent();
            AgingfurnaceConfig = new AgingfurnaceConfig()
            {
                AgingfurnacePlcs = new List<AgingfurnacePlc>()
                 {
                      new AgingfurnacePlc()
                      {
                           OmronConfig = new Communication.Configs.OmronConfig()
                           {
                                 DeviceName ="老化炉1号",
                                 IP ="123.123.23.10",
                                 Port = 9600
                           },
                           Storages = new List<StorageDetail>()
                           {
                                new StorageDetail()
                                {
                                    Name = "一层库1",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30 
                                },
                                new StorageDetail()
                                {
                                    Name = "一层库2",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                                new StorageDetail()
                                {
                                    Name = "一层库3",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30 
                                },
                                new StorageDetail()
                                {
                                    Name = "一层库4",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                                new StorageDetail()
                                {
                                    Name = "二层库1",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30
                                },
                                new StorageDetail()
                                {
                                    Name = "二层库2",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                                new StorageDetail()
                                {
                                    Name = "二层库3",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30
                                },
                                new StorageDetail()
                                {
                                    Name = "二层库4",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                                new StorageDetail()
                                {
                                    Name = "三层库1",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30
                                },
                                new StorageDetail()
                                {
                                    Name = "三层库2",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                                new StorageDetail()
                                {
                                    Name = "三层库3",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30
                                },
                                new StorageDetail()
                                {
                                    Name = "三层库4",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                                new StorageDetail()
                                {
                                    Name = "三层库1",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30
                                },
                                new StorageDetail()
                                {
                                    Name = "三层库2",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                                new StorageDetail()
                                {
                                    Name = "三层库3",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30
                                },
                                new StorageDetail()
                                {
                                    Name = "三层库4",
                                    Ktemp1 = 10,
                                    Ktemp2 = 20,
                                    FyRealValue = 30

                                },
                           }
                        

                      } 

                 }
            };
        }

        protected override bool SelfCheck()
        {
            ShowMsg("自检成功！");
            return true;
        }

        protected override bool Stop()
        {
            ShowError("停止运行！");
            return true;
        }

        protected override void Run()
        {
            ShowMsg($"运行中{Guid.NewGuid()}");
        }

        public override string ConfigPath => throw new NotImplementedException();
    }
}
