using System;
using System.Net.WebSockets;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Utility.SocketHelper
{

    public class WebSocketClient
    {
        private ClientWebSocket webSocket;
        public event Action<string> OnReceiveData;
        private string serverUrl;
        private bool isRunning = true;
        private readonly TimeSpan reconnectDelay = TimeSpan.FromSeconds(5);

        public async void StartClient(string url)
        {
            serverUrl = url;
            webSocket = new ClientWebSocket();
            await ConnectToServer();

            _ = Task.Run(async () => await ReceiveData());
        }

        // 连接到服务器
        private async Task ConnectToServer()
        {
            while (isRunning)
            {
                try
                {
                    await webSocket.ConnectAsync(new Uri(serverUrl), CancellationToken.None);
                    OnReceiveData?.Invoke("成功连接到 WebSocket 服务器.");
                    break;  // 成功连接后退出循环
                }
                catch (Exception ex)
                {
                    OnReceiveData?.Invoke($"连接失败，5秒后重试...{ex.Message}");
                    webSocket = new ClientWebSocket();
                    await Task.Delay(reconnectDelay);  // 等待 5 秒后重连 
                }
            }
        }

        // 接收数据
        private async Task ReceiveData()
        {
            var buffer = new byte[1024 * 4];

            while (isRunning && webSocket.State == WebSocketState.Open)
            {
                try
                {
                    var result = await webSocket.ReceiveAsync(new ArraySegment<byte>(buffer), CancellationToken.None);
                    if (result.MessageType == WebSocketMessageType.Close)
                    {
                        OnReceiveData?.Invoke("服务器关闭连接，尝试重连...");
                        await Reconnect();
                    }
                    else
                    {
                        var message = Encoding.UTF8.GetString(buffer, 0, result.Count);
                        OnReceiveData?.Invoke(message);
                    }
                }
                catch (WebSocketException)
                {
                    OnReceiveData?.Invoke("连接中断，尝试重连...");
                    await Reconnect();
                }
            }
        }

        // 断开重连
        private async Task Reconnect()
        {
            webSocket.Dispose();  // 清理旧连接
            webSocket = new ClientWebSocket();
            await ConnectToServer();  // 重新尝试连接
        }

        // 发送消息
        public async Task SendMsg(string message)
        {
            if (webSocket.State == WebSocketState.Open)
            {
                var buffer = Encoding.UTF8.GetBytes(message);
                await webSocket.SendAsync(new ArraySegment<byte>(buffer), WebSocketMessageType.Text, true, CancellationToken.None);
            }
        }

        // 停止客户端
        public async void StopClient()
        {
            isRunning = false;
            if (webSocket.State == WebSocketState.Open)
            {
                await webSocket.CloseAsync(WebSocketCloseStatus.NormalClosure, "客户端关闭", CancellationToken.None);
            }
            webSocket.Dispose();
        }
    }
}