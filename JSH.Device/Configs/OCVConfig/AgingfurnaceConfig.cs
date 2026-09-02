using Communication;
using Communication.Configs;
using JSH.Device.Controls;
using JSH.Device.ViewModel;
using PropertyTools.DataAnnotations;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.OCVConfig
{
    public class AgingfurnaceConfig:ConfigBase
    {
        public List<AgingfurnacePlc> AgingfurnacePlcs { get;set; }
    }

    public class AgingfurnacePlc
    { 
       public OmronConfig OmronConfig { get; set; }

       public List<StorageDetail> Storages { get; set; }
    }
     
    public class StorageDetail : ViewModelBase
    {
        private int ktemp1;
        private int ktemp2;
        private int fyRealValue;

        public string Name { get; set; }

        public int Ktemp1 { get => ktemp1; set => SetProperty(ref ktemp1, value); }
        public int Ktemp2 { get => ktemp2; set => SetProperty(ref ktemp2, value); }

        [LDisplayName("负压设定值")]
        public int FYValue { get; set; }

        [Browsable(false)]
        public int FyRealValue { get => fyRealValue; set => SetProperty(ref fyRealValue, value); }

    }
}
