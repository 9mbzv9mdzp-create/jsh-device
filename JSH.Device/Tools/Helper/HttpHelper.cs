 
using Newtonsoft.Json;
using RestSharp;
using System;
using System.Net;
using System.Threading.Tasks;
using JSH.Device.Tools.Helper.Models;
using DataBase.Entity; 
using System.Collections.Generic;
using Newtonsoft.Json.Linq;
namespace Helper
{
    public class HttpHelper
    { 
        public string URL { get; set; }
        public HttpHelper(string url)
        {
            URL=url;
        }
        private static async Task<T> CallApi<T>( string urlAll, Method method, object  body = null, string header = null) where T : class,new()
        {
            T def;
            using (RestClient client = new RestClient(urlAll))
            {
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
        /// <summary>
        ///  Get请求
        /// </summary>
        /// <typeparam name="Result">接口返回结果</typeparam>
        /// <param name="urlAll"></param>
        /// <returns></returns>
        public static async Task<Result> Get<Result>(string urlAll) where Result : class,new()
        {
          return  await CallApi<Result>(urlAll, Method.Get);
        }

    
        /// <summary>
        /// Post 请求
        /// </summary>
        /// <typeparam name="Result">接口返回结果</typeparam>
        /// <typeparam name="Body">传入实体</typeparam>
        /// <param name="urlAll"></param>
        /// <param name="body"></param>
        /// <returns></returns>
        public static async Task<Result> Post <Result,Body>(string urlAll,Body body,string header=null) where Body : class, new() where Result : class,new()
        { 
            return await CallApi<Result>(urlAll, Method.Post, body, header);
        } 

    }
}
