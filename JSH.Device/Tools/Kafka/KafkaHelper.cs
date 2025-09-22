using Communication.MsgBase;
using Confluent.Kafka;
using JSH.Device.Tools.PropertyGird;
using Newtonsoft.Json;
using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Timers;
using Utility.Event;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.TaskbarClock;

namespace JSH.Device.Tools.Kafka
{
    public class KafkaHelper : SimpleMsgBase, IDisposable
    {
        private readonly IProducer<string, string> _producer;
        private readonly string _bootstrapServers;

        public KafkaHelper(string bootstrapServers, string clientId = null)
        {
            _bootstrapServers = bootstrapServers;

            var config = new ProducerConfig
            {
                BootstrapServers = bootstrapServers,
                ClientId = clientId ?? Guid.NewGuid().ToString()
            };

            _producer = new ProducerBuilder<string, string>(config).Build();
        }

        /// <summary>
        /// 发送消息到 Kafka
        /// </summary>
        public void Produce(string topic, string key, string message)
        {
            try
            {
                _producer.Produce(
                    topic,
                    new Message<string, string> { Key = key, Value = message },new Action<DeliveryReport<string, string>>((s) =>
                    { 
                        ShowMsg($"[Kafka] 发送至 to {s.Message}");
                    }));

            }
            catch (ProduceException<string, string> ex)
            {
                ShowMsg($"[Kafka] 发送失败: {ex.Error.Reason}");
            }
        }

        /// <summary>
        /// 消费消息（订阅模式）
        /// </summary>
        public void Consume(string topic, string groupId, CancellationToken token)
        {
            var config = new ConsumerConfig
            {
                BootstrapServers = _bootstrapServers,
                GroupId = groupId,
                AutoOffsetReset = AutoOffsetReset.Earliest
            };

            using (var consumer = new ConsumerBuilder<string, string>(config).Build())
            {
                consumer.Subscribe(topic); 
                Task.Run(() =>
                {
                    try
                    {
                        while (!token.IsCancellationRequested)
                        {
                            var cr = consumer.Consume(token);
                            ShowMsg($"[Kafka] Consumed: {cr.Message.Key} -> {cr.Message.Value}");
                        }
                    }
                    catch (OperationCanceledException) { }
                    finally
                    {
                        consumer.Close();
                    }
                }, token);
            }
        }

        public void Dispose()
        {
            _producer?.Dispose();
        }
    }
    public delegate T GetData<T>(CStatusUploadConfig type) where T : CcsData, new();
    public class UploadHandle
    {
        CStatusUploadConfig csConfig;
        KafkaHelper _kafka;
        System.Timers.Timer time;
        public CStatusUploadConfig CsConfig { get => csConfig; private set => csConfig = value; }
        public KafkaHelper Kafka { get => _kafka; set => _kafka = value; }

        public event GetData<CcsData> GetUploadData;


        public UploadHandle(CStatusUploadConfig config)
        {
            CsConfig = config;
            Kafka = new KafkaHelper($"{CsConfig.ServerIp}:{CsConfig.ServerPort}");
            time = new System.Timers.Timer();
            if (CsConfig.Interval < 1000)
            {
                CsConfig.Interval = 1000;
            }
            time.Interval = CsConfig.Interval;
            time.Elapsed += Time_Elapsed;
            time.Start();
        }
        private void Time_Elapsed(object sender, ElapsedEventArgs e)
        {
            Kafka.Produce(CsConfig.TopicType.ToString(), CsConfig.deviceCode, JsonConvert.SerializeObject(GetUploadData(csConfig)));
        }

        /// <summary>
        /// 推送一次消息
        /// </summary>
        public void Send(KafkaTopicType type, CcsData deviceData)
        {
            string topic = type.ToString();
            string json = JsonConvert.SerializeObject(deviceData);
            Kafka.Produce(topic, deviceData.deviceCode, json);
        }


        public void ShutDown()
        {
            Kafka.Dispose();
            time.Stop();
        }
    }
    public class CStatusUploadConfig
    {
        public bool Enable { get; set; }
        public string ServerIp { get; set; }
        public string ServerPort { get; set; }

        [DisplayName("上传间隔(毫秒)")]
        public int Interval { get; set; } = 1000;


        [DisplayName("是否使用触发上传")]
        public bool UploadByTrigger { get; set; }

        [DisplayName("触发对象")]
        [ComboBoxBySP(typeof(BaseEventArgs))]
        public string TriggerName { get; set; }
        /// <summary>
        /// 基地
        /// </summary>
        public string site { get; set; }
        /// <summary>
        /// 拉线
        /// </summary>
        public string line { get; set; }
        /// <summary>
        /// 设备码
        /// </summary>
        public string deviceCode { get; set; }
        /// <summary>
        /// 工序
        /// </summary>
        public string processCode { get; set; }

        [DisplayName("Topic类型")]
        public KafkaTopicType TopicType { get; set; }

    }
    public enum KafkaTopicType
    {
        ccs_setting_data_topic = 1,
        ccs_running_data_topic = 2 ,
        ccs_production_data_topic =3 ,
        ccs_alarm_data_topic = 4
    } 
    public class CcsData
    {
        /// <summary>
        /// 基地
        /// </summary>
        public string site { get; set; }
        /// <summary>
        /// 拉线
        /// </summary>
        public string line { get; set; }
        /// <summary>
        /// 时间格式 yyyy-MM-dd HH:mm:ss
        /// </summary>
        public string time { get; set; }
        /// <summary>
        /// 设备码
        /// </summary>
        public string deviceCode { get; set; }
        /// <summary>
        /// 工序
        /// </summary>
        public string processCode { get; set; }
        /// <summary>
        /// 设备数据
        /// </summary>
        public object deviceData { get; set; }
    }

 

    public static class DeviceDataExtensions
    {
        /// <summary>
        ///   将对象转换成 key value 形式 ,实体方法， 详情见：<see cref="ToDeviceDataByObject"/>
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="data"></param>
        /// <returns></returns>
        public static List<dynamic> ToDeviceDataByEntity<T>(this T data) where T : class, new()
        {
            return ToDeviceDataByObject(data);
        }
        /// <summary>
        /// 将对象转换成 key value 的json形式
        /// <code>
        ///  //示例
        ///  public class OCVData
        ///  {
        ///      public double VoltageLower { get; set;}
        ///      
        ///      public double VoltageUpper { get; set;}
        ///      ...
        ///  }
        /// 
        ///  经过方法转换后 
        ///  [{
        ///     "key": "VoltageLower",
        ///     "value": "1.00"
        /// },
        /// {
        ///     "key": "VoltageUpper",
        ///     "value": "5.00"
        /// }]
        /// </code>
        /// </summary>
        /// <param name="data"></param>
        /// <returns></returns>
        /// <exception cref="ArgumentNullException"></exception>
        public static List<dynamic> ToDeviceDataByObject(this object data)
        {
            if (data == null) throw new ArgumentNullException("data");
            var type = data.GetType();
            List<dynamic> list = new List<dynamic>();
            try
            { 
                foreach (var prop in type.GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance))
                {
                    // 跳过索引器属性
                    if (prop.GetIndexParameters().Length > 0) continue;
                    list.Add(new
                    {
                        key = prop.Name,
                        value = prop.GetValue(data)
                    });
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return list;
        }

        /// <summary>
        /// 将字典转换成 key value 的json形式,其中字典的value 也会转换成[<see cref="ToDeviceDataByObject(object)"/>]形式。
        /// <code>
        /// 经过方法转换后 
        /// "key": "01", 
        /// "value": [{
        ///              "key": "RealChannel",
        ///              "value": "0"
        ///           },
        ///           {
        ///              "key": "Voltage",
        ///              "value": "0"
        ///            }
        ///           ]
        ///       }  
        /// </code>
        /// </summary>
        /// <param name="dic"></param>
        /// <returns></returns>
        /// <exception cref="ArgumentNullException"></exception>
        public static List<dynamic> ToDeviceDataByDic<T>(this Dictionary<string, T> dic) where T : class, new()
        {
            if (dic == null) throw new ArgumentNullException("dic");
            if (dic.Count == 0) return new List<dynamic>();
            List<dynamic> list = new List<dynamic>();
            foreach (var keyValue in dic)
            {
                list.Add(new
                {
                    key = keyValue.Key,
                    value = keyValue.Value.ToDeviceDataByObject()
                });
            }
            return (list);
        }
        public static List<dynamic> ToDeviceDataByList(this IList data) 
        {
            if (data == null) throw new ArgumentNullException("data");
            if (data.Count == 0) return new List<dynamic>();
            List<dynamic> list = new List<dynamic>();
            int count = 0;
            foreach (var item in data)
            {
                list.Add(new
                {
                    key = count++,
                    value = item.ToDeviceDataByObject()
                });
            }
            return (list);
        }
    }
}
