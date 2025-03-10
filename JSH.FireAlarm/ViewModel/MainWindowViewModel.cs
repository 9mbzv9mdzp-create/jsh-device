using JSH.FireAlarm.Models;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.FireAlarm.ViewModel
{
    public class MainWindowViewModel : ViewModelBase
    {
        private ObservableCollection<EquipmentStatusModel> equipmentStatuses;

        public MainWindowViewModel()
        {
            if (InDesignMode)
            { 
                EquipmentStatuses = new ObservableCollection<EquipmentStatusModel>()
            {
                new EquipmentStatusModel()
                {
                        EquipmentId = 1,
                        EquipmentName = "RGV",
                        EquipmentStatus =new ObservableCollection<Tools.FireAlarmData>()
                        {
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                        }
                },
                new EquipmentStatusModel()
                {
                        EquipmentId = 2,
                        EquipmentName = "RGV1",
                        EquipmentStatus =new ObservableCollection<Tools.FireAlarmData>()
                        {
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                            new Tools.FireAlarmData(){ SLCode = "123", STCode="2222"},
                        }
                },
                new EquipmentStatusModel()
                {
                        EquipmentId = 3,
                        EquipmentName = "RGV2",
                        EquipmentStatus =new ObservableCollection<Tools.FireAlarmData>()
                        {

                        }
                }
            }; 
            }
        }

       

        public ObservableCollection<EquipmentStatusModel> EquipmentStatuses { get => equipmentStatuses; set => SetProperty(ref equipmentStatuses,value); }
    }
}
