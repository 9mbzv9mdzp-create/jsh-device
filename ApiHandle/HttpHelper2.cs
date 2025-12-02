using Communication;
using Communication.MsgBase;
using Newtonsoft.Json;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;

namespace ApiHandle
{
    public class HttpHelper2 : SimpleMsgBase
    {
        public static HttpHelper2 instance;
        public static HttpHelper2 Instance
        {
            get
            {
                if (instance == null)
                {
                    instance = new HttpHelper2();
                }
                return instance;
            }
        }
        private async Task<T> CallApi<T>(string urlAll, Method method, object body = null, string header = null) where T : class, new()
        {
            T def;
            string data = string.Empty;
            string rspMsg = string.Empty;
            Stopwatch stopwatch = Stopwatch.StartNew();
            string interfaceName = urlAll.Split('/').Last();

            using (RestClient client = new RestClient(urlAll))
            {
                data = JsonConvert.SerializeObject(body);
                RestRequest request = new RestRequest() { Method = method };
                if (header != null)
                {
                    request.AddHeader("Authorization", header);
                }
                if (body != null)
                {
                    var str = JsonConvert.SerializeObject(body);
                    request.AddParameter("application/json", JsonConvert.SerializeObject(body), ParameterType.RequestBody);
                }
                var response = await client.ExecuteAsync(request);
                stopwatch.Stop();
                ShowMsg(AppendMsg(urlAll, interfaceName, stopwatch.ElapsedMilliseconds, data, rspMsg = response.Content), interfaceName);
                if (response.StatusCode == HttpStatusCode.OK && response.Content != null)
                {
                    def = JsonConvert.DeserializeObject<T>(response.Content) ?? (def = new T());
                }
                else
                {
                    throw new Exception($"Message:{response.ErrorMessage}\r\nStatusCode:{response.StatusCode}\r\n Content:{response.Content}");
                }
            }
            return def;
        }


        private string AppendMsg(string url, string interfaceName, long stime, string req, string rsp)
        {
            StringBuilder sb = new StringBuilder();
            sb.AppendLine();
            sb.Append("----------------");

            sb.AppendLine();
            sb.Append("接口地址:");
            sb.Append(url);

            sb.AppendLine();
            sb.Append("调用时间:");
            sb.Append(DateTime.Now.ToString());

            sb.AppendLine();
            sb.Append("调用时长:");
            sb.Append(stime);

            sb.AppendLine();
            sb.Append("写入数据:");
            sb.Append(req);

            sb.AppendLine();
            sb.Append("返回信息:");
            sb.Append(rsp);

            sb.AppendLine();
            sb.Append("----------------");
            return sb.ToString();

        }
        /// <summary>
        /// Post 请求
        /// </summary>
        /// <typeparam name="Result">接口返回结果</typeparam>
        /// <typeparam name="Body">传入实体</typeparam>
        /// <param name="urlAll"></param>
        /// <param name="body"></param>
        /// <returns></returns>
        public async Task<Result> Post<Result, Body>(string urlAll, Body body, string header = null) where Body : class, new() where Result : class, new()
        {
            return await CallApi<Result>(urlAll, Method.Post, body, header);
        }


        public string Get(string urllAll, object body = null, object header = null)
        {
            return CallApi(urllAll, Method.Get, body, header).Result;
        }
        public string Post(string urllAll, object body = null, object header = null)
        {
            return CallApi(urllAll, Method.Post, body, header).Result;
        }
        public async Task<string> CallApi(string urlAll, Method method, object body = null, object header = null)
        {
            string data = string.Empty;
            string rspMsg = string.Empty;
            Stopwatch stopwatch = Stopwatch.StartNew();
            string interfaceName = urlAll.Split('/').Last();

            using (RestClient client = new RestClient(urlAll))
            {
                data = JsonConvert.SerializeObject(body);
                RestRequest request = new RestRequest() { Method = method };
                if (header != null)
                {
                    var headerType = header.GetType();
                    if (headerType == typeof(string))
                    {
                        request.AddHeader("Authorization", header.ToString());
                    }
                    else if(headerType == typeof(Dictionary<string,object>))
                    {
                        var keyValues = (Dictionary<string,object>)header;
                        foreach (var item in keyValues.Keys)
                        {
                            request.AddHeader(item, keyValues[item].ToString());
                        }
                    }
                }
                if (body != null)
                {
                    var str = JsonConvert.SerializeObject(body);
                    request.AddParameter("application/json", JsonConvert.SerializeObject(body), ParameterType.RequestBody);
                }
                var response = await client.ExecuteAsync(request);
                stopwatch.Stop();
                ShowMsg(AppendMsg(urlAll, interfaceName, stopwatch.ElapsedMilliseconds, data, rspMsg = response.Content), interfaceName);
                if (response.StatusCode == HttpStatusCode.OK && response.Content != null)
                {
                    return response.Content ?? $"{urlAll}:返回空数据！";
                }
                else
                {
                    throw new Exception($"Message:{response.ErrorMessage}\r\nStatusCode:{response.StatusCode}\r\n Content:{response.Content}");
                }
            }
        }
    }

}
