using Communication.MsgBase;
using JSH.Device.Tools.MQTT;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.FireAlarm.Tools.MQTT
{
    public class DTSClinetManager :SimpleMsgBase
    {

        public DTSClinetManager(List<MQTTConfig> configs)
        {
            Configs = configs ?? throw new ArgumentNullException($"传入空的配置`{configs}`");
            CreateListen();
        }
        private List<MQTTDeviceAlarm> deviceAlarms = new List<MQTTDeviceAlarm>();
        public List<MQTTConfig> Configs { get; }

        private void CreateListen()
        {
            foreach (MQTTConfig config in Configs)
            {
                var deviceAlarm = new MQTTDeviceAlarm(config);
                deviceAlarm.Log += (s, e) =>
                {
                    LogEvent(deviceAlarm, new Communication.Interface.LogEventArgs()
                    {
                        ErrorCode = e.ErrorCode,
                        Message = e.Message,
                        IsSuccess = e.IsSuccess,
                        Level = e.Level,
                        LogName = e.LogName,
                        LogTime = e.LogTime,
                    });
                };
                deviceAlarms.Add(deviceAlarm);
            }
        }

        public async void StartClientsListen()
        {
            foreach (var device in deviceAlarms)
            {
                await device.StartClient();
            }
        }
        public void StopClientListen()
        {
            foreach(var device in deviceAlarms)
            {
                device.StopClient();
            }
        }

        public override string ToString()
        {
            return  "DTS客户端管理器MQTT";
        }

    }
}
