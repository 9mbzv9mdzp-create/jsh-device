using Communication.Interface;
using JSH.FireAlarm.Tools;
using JSH.FireAlarm.ViewModel;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Media;
using Utility.Extensions;

namespace JSH.FireAlarm.Models
{
    public class EquipmentStatusModel : ViewModelBase
    {
        private ObservableCollection<FireAlarmData> equipmentStatus;
        private SolidColorBrush alarmColor = new SolidColorBrush(Color.FromArgb(0xFF, 0x2B, 0x70, 0xCF));
        private bool inAlarm;

        public int EquipmentId { get; set; }
        public string EquipmentName { get; set; }

        public bool InAlarm { get => inAlarm; set => SetProperty(ref inAlarm, value);  }

        public SolidColorBrush AlarmColor { get => alarmColor; set => SetProperty(ref alarmColor, value); }
        public ObservableCollection<FireAlarmData> EquipmentStatus
        {
            get => equipmentStatus;
            set
            {
                if (SetProperty(ref equipmentStatus, value) && value.Count() > 0)
                {
                    AlarmColor = Brushes.Red;
                    InAlarm = true;
                    foreach (var item in equipmentStatus)
                    {
                        if (!GlobalPara.StroageAlarmSL.Contains($"{EquipmentId}.{EquipmentName}.{item.SLCode}.{item.STCode}"))
                        {
                            GlobalPara.StroageAlarmSL.Add($"{EquipmentId}.{EquipmentName}.{item.SLCode}.{item.STCode}");
                        }
                    }
                }
                else
                {
                    AlarmColor = new SolidColorBrush(Color.FromArgb(0xFF, 0x2B, 0x70, 0xCF));
                    InAlarm = false;

                    var targets = GlobalPara.StroageAlarmSL.Where(a=> a.Split('.')[0].CastTo(0) == EquipmentId).ToList();

                    foreach (var target in targets)
                    {
                        GlobalPara.StroageAlarmSL.Remove(target);
                    }
                }
            }
        }

 




  
    }
}
