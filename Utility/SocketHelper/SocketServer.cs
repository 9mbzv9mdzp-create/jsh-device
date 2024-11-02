using System.Net.Sockets;
using System.Net;
using System.Text;
using Newtonsoft.Json;
using System.Collections.Generic;
using System;
using System.Threading;

namespace Utility.SocketHelper { 
public class SocketServer
{
    private List<Socket> clients = new List<Socket>();
    private Socket serverSocket;

    public void StartServer(int port)
    {
        serverSocket = new Socket(AddressFamily.InterNetwork, SocketType.Stream, ProtocolType.Tcp);
        serverSocket.Bind(new IPEndPoint(IPAddress.Any, port));
        serverSocket.Listen(10);

        Console.WriteLine("Server started on port " + port);

        Thread acceptThread = new Thread(AcceptClients);
        acceptThread.Start();
    }

    private void AcceptClients()
    {
        while (true)
        {
            try
            {
                Socket clientSocket = serverSocket.Accept();
                lock (clients)
                {
                    clients.Add(clientSocket);
                }
                Console.WriteLine("New client connected.");
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error accepting clients: " + ex.Message);
            }
        }
    }
    public void SendMsg<T>(T msg) where T : class, new()
    {
        if (msg == null) return;
        BroadcastLog(JsonConvert.SerializeObject(msg));
    }
    public void BroadcastLog(string logMessage)
    {
        byte[] data = Encoding.UTF8.GetBytes(logMessage);

        lock (clients)
        {
            for (int i = clients.Count - 1; i >= 0; i--)
            {
                try
                {
                    clients[i].Send(data);
                }
                catch (Exception ex)
                {
                    Console.WriteLine("Error sending data to client: " + ex.Message);
                    clients[i].Close();
                    clients.RemoveAt(i);
                }
            }
        }
    }

    public void StopServer()
    {
        lock (clients)
        {
            foreach (var client in clients)
            {
                client.Close();
            }
            clients.Clear();
        }
        serverSocket.Close();
    }
}
}