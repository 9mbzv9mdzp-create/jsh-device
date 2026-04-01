using Communication.Configs;
using Communication.DataAnnotations;
using System;
using System.Net.Http;
using System.Net.NetworkInformation;
using System.Net.Sockets;
using System.Text; 

namespace Communication.TCP
{
    [DependOn(typeof(TCPClientConfig))]
    public sealed class TCPClientComm : TCPBase
    {

        private Socket socket;
        byte[] buffer = new byte[2048];
        private new TCPClientConfig Config => base.Config as TCPClientConfig;
        /// <summary>
        /// <see cref="UseAsync"/>为真，当连接成功之后，接收到服务器的消息后产生事件
        /// 
        /// </summary>
        public event Action<object,object> OnAsyncReceivedData;
        private int PingTimeout => 5000;
        private object _pingLock = new object();

        /// <summary>
        /// 使用异步
        /// <para>当为true之后，在连接之后则会自动监听来自服务端的回复，使用<see cref="OnAsyncReceivedData"/>监听来自服务端的信息</para>
        /// </summary>
        public bool UseAsync { get; set; } = false;
        public TCPClientComm() { }
        public TCPClientComm(TCPClientConfig config) : base(config)
        {

        }
        public override bool IsConnected => socket != null && socket.Connected;// TryPing();

        public override bool IsConnectIp => TryPing();

        public override Result Connect()
        {
            if (socket?.Connected ?? false)
            {
                var result = new Result() { IsSuccess = true };

                if (!CheckPingTimeout(out var resultCheck))
                {
                    return resultCheck;
                }
                return result;
            }

            socket?.Close();
            socket?.Dispose();
            socket = new Socket(AddressFamily.InterNetwork, SocketType.Stream, ProtocolType.Tcp)
            {
                ReceiveTimeout = Config.ReceiveTimeOut,
                SendTimeout = Config.SendTimeOut
            };
            buffer = new byte[Config.BufferSize];

            socket.Connect(Config.IP, Config.Port);

            if (UseAsync)
            {
                socket.BeginReceive(buffer, 0, buffer.Length, SocketFlags.None, OnReceiveCallback, null);
            }

            return GetReuslt($"{Config.IP}:{Config.Port}连接成功！", socket.Connected);
        }

        protected override bool TryPing()
        {
            lock (_pingLock)
            {
                if (!(Config is TCPClientConfig tcp)) return false;
                var pingReuslt = ping.Send(tcp.IP, PingTimeout);//Ping.Send() 方法是同步的，如果不加同步锁会导致抛错
                return pingReuslt.Status == IPStatus.Success;
            }
        }

        public override Result Disconnect()
        {
            socket?.Close();
            socket?.Dispose();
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
            if (socket == null)
            {
                return new ResultFormat()
                {
                    IsSuccess = false,
                    Message = GetReuslt("未建立连接").Message
                };
            }
            int retry = 0;
            while (retry < 3)
            {
                try
                {
                    if (!CheckPingTimeout(out var resultCheck))
                    {
                        return new ResultFormat(resultCheck);
                    }

                    int bytesRead = socket.Receive(buffer);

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
                catch (Exception)
                {
                    Connect();
                    retry++;
                    if (retry >= 3)
                        throw;

                }
            }
            return new ResultFormat() { IsSuccess = false, Message = "读取超时！" };
        }
        public override Result Write(string value) => Write(new WriteFormat() { Address = value });
        public override Result Write(WriteFormat wf)
        {
            int retry = 0;
            while (retry < 3)
            {
                try
                {
                    if (socket == null)
                    {
                        return GetReuslt("未建立连接", false);
                    }

                    if (!CheckPingTimeout(out var resultCheck))
                    {
                        return resultCheck;
                    }

                    byte[] bytes = null;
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
                    if (Config.AutoLinefeed)
                    {
                        bytes = SpliceTwoByteArray(bytes, new byte[] { 0x0A });
                    }
                    socket.Send(bytes, 0, bytes.Length, SocketFlags.None);
                    return new Result() { Message = "写入成功", IsSuccess = true };
                }
                catch (Exception)
                {
                    Connect();
                    retry++;
                    if (retry >= 3)
                        throw;

                }
            }
            return new Result() { IsSuccess = false, Message = "写入超时！" };
        }
        public static byte[] SpliceTwoByteArray(byte[] bytes1, byte[] bytes2)
        {
            if (bytes1 == null && bytes2 == null) return null;
            if (bytes1 == null) return bytes2;
            if (bytes2 == null) return bytes1;

            byte[] buffer = new byte[bytes1.Length + bytes2.Length];
            bytes1.CopyTo(buffer, 0);
            bytes2.CopyTo(buffer, bytes1.Length);
            return buffer;
        }


        //-------------私有方法

        /// <summary>
        /// 读取回调
        /// </summary>
        /// <param name="asyncResult"></param>
        private void OnReceiveCallback(IAsyncResult asyncResult)
        {
            try
            {
                int bytesRead = socket.EndReceive(asyncResult);
                if (bytesRead > 0)
                {
                    string dataReceived;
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
                    OnAsyncReceivedData?.Invoke(this, dataReceived);

                    buffer = new byte[Config.BufferSize];
                    socket.BeginReceive(buffer, 0, buffer.Length, SocketFlags.None, OnReceiveCallback, null);
                }
            }
            catch (SocketException ex)
            {
                GetReuslt($"Socket异常: {ex.Message}", false);
            }
        }

    }
}
