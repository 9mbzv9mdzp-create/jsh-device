using Newtonsoft.Json;
using RestSharp;
using System.Diagnostics;
using System.IO;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace Helper
{
    public static class HttpHelper
    {

        private static async Task<T> PostRequestAsync<T>(string url, object body) where T : class, new()
        {
            T def;
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
            Stopwatch stopWatch = new Stopwatch();
            stopWatch.Start();
            request.Method = "POST";
            request.ContentType = "application/json";
            int maxCount = 3;
            int count = 0;
            //do
            //{
            //    try
            //    {
            var json = JsonConvert.SerializeObject(body);
            using (StreamWriter streamWriter = new StreamWriter(await request.GetRequestStreamAsync()))
            {
                await streamWriter.WriteAsync(json);
                await streamWriter.FlushAsync();
            }

            using (HttpWebResponse response = (HttpWebResponse)await request.GetResponseAsync())
            {
                using (StreamReader reader = new StreamReader(response.GetResponseStream()))
                    if (response.StatusCode == HttpStatusCode.OK)
                    {
                        string responseText = await reader.ReadToEndAsync();
                        def = JsonConvert.DeserializeObject<T>(responseText) ?? (def = new T());
                    }
                    else
                    {
                        count++;
                        def = new T();
                    }
            }


            //    }
            //    catch
            //    {
            //        count++;
            //        def = new();
            //    }
            //} while (count < maxCount); 
            return def;
        }

        private static async Task<T> CallApi<T>(string urlAll, Method method, object body = null) where T : class, new()
        {
            T def;
            using (RestClient client = new RestClient(urlAll))
            {
                RestRequest request = new RestRequest() { Method = method };
                if (body != null)
                    request.AddParameter("application/json", body, ParameterType.RequestBody);
                var response = await client.ExecuteAsync(request);
                if (response.StatusCode == HttpStatusCode.OK && response.Content != null)
                {
                    def = JsonConvert.DeserializeObject<T>(response.Content) ?? (def = new T());
                }
                else
                {
                    def = new T();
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
        public static async Task<Result> Get<Result>(string urlAll) where Result : class, new()
        {
            return await CallApi<Result>(urlAll, Method.Get);
        }
        /// <summary>
        /// Post 请求
        /// </summary>
        /// <typeparam name="Result">接口返回结果</typeparam>
        /// <typeparam name="Body">传入实体</typeparam>
        /// <param name="urlAll"></param>
        /// <param name="body"></param>
        /// <returns></returns>
        public static async Task<Result> Post<Result, Body>(string urlAll, Body body) where Body : class, new() where Result : class, new()
        {
            return await PostRequestAsync<Result>(urlAll, body);
        }

    }
}
