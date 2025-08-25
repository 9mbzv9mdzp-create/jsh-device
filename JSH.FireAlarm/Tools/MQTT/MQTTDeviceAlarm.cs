using Communication.MsgBase;
using MQTTnet;
using MQTTnet.Client;
using MQTTnet.Protocol;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace JSH.Device.Tools.MQTT
{
  
    public class MQTTConfig
    {
        [Category("设置|通讯设置")]
        [DisplayName("通讯地址")]
        public string Broker { get; set; }
        [DisplayName("端口")]
        [Category("设置|通讯设置")]
        public int Port { get; set; }
        [DisplayName("用户名")]
        [Category("设置|通讯设置")]
        public string UserName { get; set; }
        [DisplayName("密码")]
        [PasswordPropertyText]
        [Category("设置|通讯设置")]
        public string Password { get; set; }
        [DisplayName("设备编码")]
        [Category("设置|通讯设置")]
        public int DeviceCode {  get; set; }
        /// <summary>
        /// 数据上行（设备状态）
        /// </summary>
        [DisplayName("数据上行（设备状态）")]
        [Category("设置|上行设置")]
        public string PublishDeviceStatusTopic { get; set; } = "/deviceTopic/status/receive/{0}";
        /// <summary>
        /// 数据上行（设备报警）
        /// </summary>
        [DisplayName("数据上行（设备报警）")]
        [Category("设置|上行设置")]
        public string PublishDeviceAlarmTopic { get; set; } = "/deviceTopic/alarm/receive/{0}";
        /// <summary>
        /// 数据上行（设备结果）
        /// </summary>
        [DisplayName("数据上行（设备结果）")]
        [Category("设置|上行设置")]
        public string PublishDeviceResultTopic { get; set; } = "/deviceTopic/result/receive/{0}";
        /// <summary>
        /// 数据上行（设备配置）
        /// </summary>
        [DisplayName("数据上行（设备配置）")]
        [Category("设置|上行设置")]
        public string PublishDeviceConfigTopic { get; set; } = "/deviceTopic/config/receive/{0}";

        /// <summary>
        /// 数据下行（设备事件）
        /// </summary>
        [DisplayName("数据下行（设备事件发送）")]
        [Category("设置|上行设置")]
        public string DownlinkDeviceSendTopic { get; set; } = "/deviceTopic/{0}/event/send";
        /// <summary>
        /// 数据下行（设备数据事件）
        /// </summary>
        [DisplayName("数据下行（设备数据事件）")]
        [Category("设置|上行设置")]
        public string DownlinkDeviceEventTopic { get; set; } = "/deviceTopic/{0}/event/status";
       
    }
    public enum DeviceSendType
    {
        YB1110011101,//预停机/停机
        YB1110011109,//报警
        YB1110011114,//弹窗
        YB1110011122,//报警复位
        YB1110011136,//上传周期更新
    }
    /// <summary>
    /// 服务端发送的数据
    /// </summary>
    public class DeviceSendData
    {
        public string device_code { get; set; }
        public object event_data { get; set; }
    }
    public class MQTTDeviceAlarm : SimpleMsgBase
    {
        private IMqttClient mqttClient;
        private CancellationTokenSource _cancellationTokenSource;
        private Task _runningTask;
        private MQTTConfig config;
        private readonly object _lock = new object();

        public MQTTConfig Config { get => config; set => config = value; }
        public MQTTDeviceAlarm(MQTTConfig config)
        {
            this.Config = config ?? throw new ArgumentNullException($"传入空的配置`config`");
            
        } 
        public event Action<DeviceSendType> OnDeviceSend;
        public async Task<bool> StartClient()
        {
            if (Config == null) throw new ArgumentNullException("config");
            string clientId = Guid.NewGuid().ToString();
            _cancellationTokenSource = new CancellationTokenSource();
            var cancellationToken = _cancellationTokenSource.Token;
            var factory = new MqttFactory();
            mqttClient = factory.CreateMqttClient();
            var options = new MqttClientOptionsBuilder()
                .WithTcpServer(Config.Broker, Config.Port)
                .WithCredentials(Config.UserName, Config.Password)
                .WithClientId(clientId)
                .WithCleanSession()
                .Build();
            var connectResult = await mqttClient.ConnectAsync(options);
            connectResult = await mqttClient.ConnectAsync(options, cancellationToken);
            if (connectResult.ResultCode == MqttClientConnectResultCode.Success)
            {
                ShowMsg($"成功连接至MQTT Borker:{Config.Broker}:{Config.Port},ClinetId:[{clientId}]");
                _runningTask = Task.Run(() => RunThread(cancellationToken), cancellationToken);
                return true;
            }
            else
            {
                ShowMsg($"连接 MQTT Borker:{Config.Broker}:{Config.Port}失败，错误代码: {connectResult.ResultCode}");
                return false;
            }
        }
        public void StopClient()
        {
            lock (_lock)
            {
                // 发送取消信号
                _cancellationTokenSource?.Cancel();
                try
                {
                    // 等待任务完成
                    _runningTask.Wait(); // 等待线程结束
                    // 在使用完 MQTT 客户端后，调用 Disconnect 来关闭连接
                    mqttClient.DisconnectAsync();
                    mqttClient.Dispose();
                    _runningTask = null;
                }
                catch (OperationCanceledException)
                {
                    ShowMsg("MQTT连接线程停止：Task was cancelled.");
                }
            }
        }
        private async void RunThread(CancellationToken cancellationToken)
        {
            await Task.Run(async () =>
            {
                try
                {
                    var topics = new[]
                    {
                    string.Format(Config.PublishDeviceStatusTopic ,Config.DeviceCode),
                    string.Format(Config.PublishDeviceAlarmTopic  ,Config.DeviceCode),
                    string.Format(Config.PublishDeviceResultTopic ,Config.DeviceCode),
                    string.Format(Config.PublishDeviceConfigTopic ,Config.DeviceCode),
                    string.Format(Config.DownlinkDeviceSendTopic  ,Config.DeviceCode),
                    string.Format(Config.DownlinkDeviceEventTopic ,Config.DeviceCode)
                };
                    var filters = topics
                    .Select(t => new MqttTopicFilterBuilder()
                                    .WithTopic(t)
                                    .WithAtLeastOnceQoS()    // QoS1，也可改成 QoS0/QoS2
                                    .Build())
                    .ToArray();

                    var subscribeOptions = new MqttClientSubscribeOptionsBuilder()
                   .WithTopicFilter(topics[0], MqttQualityOfServiceLevel.AtLeastOnce)
                   .WithTopicFilter(topics[1], MqttQualityOfServiceLevel.AtLeastOnce)
                   .WithTopicFilter(topics[2], MqttQualityOfServiceLevel.AtLeastOnce)
                   .WithTopicFilter(topics[3], MqttQualityOfServiceLevel.AtLeastOnce)
                   .WithTopicFilter(topics[4], MqttQualityOfServiceLevel.AtLeastOnce)
                   .WithTopicFilter(topics[5], MqttQualityOfServiceLevel.AtLeastOnce)
                   .Build();
                    await mqttClient.SubscribeAsync(subscribeOptions);
                    mqttClient.ApplicationMessageReceivedAsync += MqttClient_ApplicationMessageReceivedAsync;
                    ShowMsg("已订阅所有主题：");
                    foreach (var t in topics)
                    {
                        ShowMsg("  " + t);
                    }
                    while (!cancellationToken.IsCancellationRequested)
                    {
                        await Task.Delay(1000, cancellationToken);
                    }
                    foreach (var t in topics)
                    {
                        await mqttClient.UnsubscribeAsync(t);
                    }
                    await mqttClient.DisconnectAsync();
                }
                catch (Exception ex)
                {
                    ShowException("MQTT订阅错误：", ex);
                }
            });
            await Task.CompletedTask;
        }

        private async Task MqttClient_ApplicationMessageReceivedAsync(MqttApplicationMessageReceivedEventArgs e)
        {
            var topic = e.ApplicationMessage.Topic;
            var segment = e.ApplicationMessage.PayloadSegment;
            if (segment.Array != null && segment.Count > 0)
            {
                string payload = Encoding.UTF8.GetString(segment.Array, segment.Offset, segment.Count);
                // 处理 payload
                ShowMsg($"接收到下行消息，主题：{topic} ，Payload：{payload}");
                var link = topic.Split('\\');
                if (link.Length < 2)
                {
                    ShowAlarm($"接收到下行主题错误，无法解析：{topic} ，Payload：{payload}", 100);
                }
                else
                {
                    var topicName = link[link.Length - 1];
                    if (topicName.ToLower() == "send")
                    {
                        var sendData = JsonConvert.DeserializeObject<DeviceSendData>(payload);
                        if (sendData.event_data is JObject eventData)
                        {
                            string instructionCode = eventData["instruction_code"]?.ToString();
                            ShowMsg($"instruction_code: {instructionCode}");
                            if (Enum.TryParse(instructionCode, out DeviceSendType result))
                            {
                                OnDeviceSend?.Invoke(result);
                            }
                            else
                            {
                                ShowAlarm($"转换失败：{instructionCode}");
                            }
                        }
                    }
                    else if (topicName.ToLower() == "status")
                    {
                        //协议 未看到 具体解析方式  24-04-16
                    }
                    else
                    {
                        ShowMsg($"主题错误，无法解析：{topicName}");
                    }
                }
            }
            else
            {
                ShowMsg($"主题 topic:{topic} Payload 为空");
            }
            await Task.CompletedTask;
        }

        /// <summary>
        /// 通用上行方法：给定完整主题和任意对象，将其序列化为 JSON 并发布
        /// </summary>
        private async Task PublishAsync(string topic, object payloadObj)
        {
            var json = JsonConvert.SerializeObject(payloadObj);
            var msg = new MqttApplicationMessageBuilder()
                .WithTopic(topic)
                .WithPayload(json)
                .WithQualityOfServiceLevel(MqttQualityOfServiceLevel.AtLeastOnce)    // QoS2，按需也可改为 QoS1/QoS0
                .WithRetainFlag(false)
                .Build();

            var result = await mqttClient.PublishAsync(msg, CancellationToken.None);
            ShowMsg($"已发布到主题 {topic}，paload:{payloadObj} 结果：{result.ReasonString}");
        }

        /// <summary>上行设备状态</summary>
        public async Task PublishStatusAsync(object body)
        => await PublishAsync(Config.PublishDeviceStatusTopic + Config.DeviceCode, body);
        /// <summary>上行设备报警</summary>
        public async Task PublishAlarmAsync(object body)
        => await PublishAsync(Config.PublishDeviceStatusTopic + Config.DeviceCode, body);

        /// <summary>上行设备结果</summary>
        public async Task PublishResultAsync(object body)
        => await PublishAsync(Config.PublishDeviceResultTopic + Config.DeviceCode, body);

        /// <summary>上行设备配置</summary>
        public async Task PublishConfigAsync(object body)
        => await PublishAsync(Config.PublishDeviceConfigTopic + Config.DeviceCode, body);

        public override string ToString()
        {
            return $"MQTT通讯_{Config.DeviceCode}";
        }
    }
}
