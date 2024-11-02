using System;
using System.Net.Sockets;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Utility.SocketHelper{ 

public class SocketClient
{
    private Socket clientSocket; 
    public event Action<string> OnReceiveData;
    private string serverAddress;
    private int serverPort;
    private bool isRunning = true;
    Thread receiveThread;
    public void StartClient(string serverAddress, int port)
    {
        Task.Run(() =>
        {
            OnReceiveData?.Invoke($"Start Connected to server.{serverAddress}:{port}");
            this.serverAddress = serverAddress;
            this.serverPort = port;
            receiveThread?.Interrupt();
            ConnectToServer();

            receiveThread = new Thread(ReceiveData);
            receiveThread.Start();

        }); 
    }
    private void ConnectToServer()
    {
        while (isRunning)
        {
            try
            {
                clientSocket = new Socket(AddressFamily.InterNetwork, SocketType.Stream, ProtocolType.Tcp);
                clientSocket.Connect(serverAddress, serverPort);
                OnReceiveData?.Invoke("Connected to server.");
                break; // 成功连接后退出重连循环
            }
            catch (SocketException)
            {
                OnReceiveData?.Invoke("Failed to connect to server. Retrying in 5 seconds...");
                Thread.Sleep(5000); // 重连间隔
            }
        }
    }
    private void ReceiveData()
    {
        byte[] buffer = new byte[1024];
        int receivedBytes;

        while (isRunning)
        {
            try
            {
                receivedBytes = clientSocket.Receive(buffer);
                if (receivedBytes > 0)
                {
                    string receivedText = Encoding.UTF8.GetString(buffer, 0, receivedBytes); 
                    OnReceiveData?.Invoke(receivedText);
                }
                else
                {
                    // 处理服务器关闭连接的情况
                    OnReceiveData?.Invoke("Server closed the connection.");
                    clientSocket.Close();
                    Reconnect();
                }
            }
            catch (SocketException)
            {
                OnReceiveData?.Invoke("Lost connection to server.");
                clientSocket.Close();
                Reconnect();
            }
            catch (ObjectDisposedException)
            {
                // 连接已经关闭
                OnReceiveData?.Invoke("Connection closed.");
                Reconnect();
            }
        }
    }
    private void Reconnect()
    {
        OnReceiveData?.Invoke("Attempting to reconnect...");
        ConnectToServer();
    }


    public void StopClient()
    {
        isRunning = false;
        clientSocket.Close();
    }
}
}