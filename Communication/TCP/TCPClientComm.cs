using Communication.Configs;
using Communication.DataAnnotations;
using System;
using System.Net.Sockets;
using System.Text; 

namespace Communication.TCP
{
    [DependOn(typeof(TCPClientConfig))]
    public sealed class TCPClientComm : TCPBase
    {
 
        TcpClient tcp;
        byte[] buffer = new byte[1024];
        private new TCPClientConfig Config => base.Config as TCPClientConfig;
        /// <summary>
        /// <see cref="UseAsync"/>为真，当连接成功之后，接收到服务器的消息后产生事件
        /// 
        /// </summary>
        public event Action<object,object> OnAsyncReceivedData;
        /// <summary>
        /// 使用异步
        /// <para>当为true之后，在连接之后则会自动监听来自服务端的回复，使用<see cref="OnAsyncReceivedData"/>监听来自服务端的信息</para>
        /// </summary>
        public bool UseAsync { get; set; } = false;
        public TCPClientComm() { }
        public TCPClientComm(TCPClientConfig config) : base(config)
        {

        }
        public override bool IsConnected => tcp != null && tcp.Connected;
        public override Result Connect()
        { 
            if (tcp?.Connected   ?? false )
            {
                var result = new Result()
                {
                    IsSuccess = true,
                };

                if (!CheckPingTimeout(out var resultCheck))
                {
                    return resultCheck;
                }
                return result;
            }
            tcp?.Close();
            tcp?.Dispose();
            tcp = new TcpClient()
            {
                ReceiveTimeout = Config.ReceiveTimeOut,
                SendTimeout = Config.SendTimeOut,
            };
            buffer = new byte[Config.BufferSize];
            tcp.Connect(Config.IP, Config.Port);
            if (UseAsync)
            { 
                tcp.GetStream().BeginRead(buffer, 0, buffer.Length, OnReadCallback, null);
            }

            return GetReuslt($"{Config.IP}:{Config.Port}连接成功！");
        }

        public override Result Disconnect()
        { 
            tcp?.Close();
            tcp?.Dispose();
            return GetReuslt($"{Config.IP}:{Config.Port}断开连接");

        }

        public override string Read() => Read(fb:null).Result?.ToString();
        public override string Read(string cmd)
        {
            Write(cmd);
            return Read();
        }
        /// <summary>
        /// 读取流上的字节数
        /// </summary>
        /// <param name="fb">空</param>
        /// <returns></returns>
        public override ResultFormat Read(ReadFormat fb = null)
        {
            if (tcp == null)
            {
                return new ResultFormat()
                {
                    IsSuccess = false,
                    Message = GetReuslt("未建立连接").Message
                };
            }
            if (!CheckPingTimeout(out var resultCheck))
            {
                return new ResultFormat( resultCheck);
            }
            tcp.GetStream().Read(buffer, 0, Config.BufferSize);

            string dataReceived = string.Empty;

            switch (Config.EncodingType)
            {
                case EncodingType.ASCII:
                    dataReceived = Encoding.ASCII.GetString(buffer);
                    break;
                case EncodingType.Default:
                    dataReceived = Encoding.Default.GetString(buffer);
                    break;
                case EncodingType.UTF8:
                    dataReceived = Encoding.UTF8.GetString(buffer);
                    break;
                default:
                    dataReceived = Encoding.Default.GetString(buffer);
                    break;
            }
   
      
            return new ResultFormat()
            {
                Result = dataReceived,
                IsSuccess = true,
            }; 
        }
        public override Result Write(string value) => Write(new WriteFormat() { Address = value });
        public override Result Write(WriteFormat wf)
        { 
            if (tcp == null)
            {
                return GetReuslt("未建立连接", false); 
            }
            if (!CheckPingTimeout(out var resultCheck))
            {
                return resultCheck;
            }
            byte[] bytes =null;

            switch (Config.EncodingType)
            {
                case EncodingType.ASCII:
                    bytes = Encoding.ASCII.GetBytes(wf.Address);
                    break;
                case EncodingType.Default:
                    bytes = Encoding.Default.GetBytes(wf.Address);
                    break;
                case EncodingType.UTF8:
                    bytes = Encoding.UTF8.GetBytes(wf.Address);
                    break;
                default:
                    bytes = Encoding.Default.GetBytes(wf.Address);
                    break;
            }
            tcp.GetStream().Write(bytes, 0, bytes.Length);
            return new Result() { Message = "写入成功", IsSuccess = true }; 
        }

     

        //-------------私有方法

        /// <summary>
        /// 读取回调
        /// </summary>
        /// <param name="asyncResult"></param>
        private void OnReadCallback(IAsyncResult asyncResult)
        { 
            var stream = tcp.GetStream();
            int bytesRead = tcp.GetStream().EndRead(asyncResult);

            if (bytesRead > 0)
            {
                string dataReceived = Encoding.UTF8.GetString(buffer, 0, bytesRead);

                OnAsyncReceivedData?.Invoke(this,dataReceived);
                buffer = new byte[Config.BufferSize];
                // 继续异步读取
                stream.BeginRead(buffer, 0, buffer.Length, OnReadCallback, null);
            } 
        }
    }
}
