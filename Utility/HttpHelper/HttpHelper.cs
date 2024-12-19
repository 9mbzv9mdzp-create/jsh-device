using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net; 
using System.Text; 
using System.Threading.Tasks;

namespace Utility.HttpHelper
{
    public class HttpHelper
    {
        // 定义一个静态变量，用于存储Token
        public static string ToKen { get; set; }
        // 定义一个静态变量，用于存储Url
        public static string Url {  get; set; } 
        // 定义一个静态方法，用于发送GET请求
        public static string HttpGet(string url, string DataStr)
        {
            // 定义一个字符串变量，用于存储返回结果
            string retStr = ""; 
            // 创建一个HttpWebRequest对象，并指定请求的Url
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url + (DataStr == "" ? "" : "?") + DataStr);
            // 设置请求方法为GET
            request.Method = "GET";
            // 设置请求的Content-Type为text/html;charset=UTF-8
            request.ContentType = "text/html;charset=UTF-8";
            // 添加Authorization头部，值为Bearer + Token
            request.Headers.Add("Authorization", "Bearer " + ToKen + "");

            // 发送请求，并获取响应
            HttpWebResponse response = (HttpWebResponse)request.GetResponse();
            // 使用using语句，确保在读取完响应流后关闭流
            using (Stream responsestream = response.GetResponseStream())
            {
                // 使用using语句，确保在读取完响应流后关闭流
                using (StreamReader reader = new StreamReader(responsestream))
                {
                    // 读取响应流中的内容，并存储到retStr变量中
                    retStr = reader.ReadToEnd();
                }
            }
            // 关闭响应
            response.Close();
            // 返回结果
            return retStr;
        }
        // 定义一个静态方法，用于发送POST请求
        public static string HttpPost(string url, string DataStr)
        {
            // 定义一个字符串变量，用于存储返回结果
            string retStr = "";
            // 创建一个HttpWebRequest对象，并指定请求的Url
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
            // 设置请求方法为POST
            request.Method = "POST";
            // 设置请求的Content-Type为application/json
            request.ContentType = "application/json";
            // 添加Authorization头部，值为Bearer + Token
            request.Headers.Add("Authorization", "Bearer " + ToKen + "");
            // 创建一个CookieContainer对象，用于存储Cookie
            CookieContainer cookies = new CookieContainer();
            // 将CookieContainer对象赋值给HttpWebRequest对象的CookieContainer属性
            request.CookieContainer = cookies;
            // 使用using语句，确保在写入完请求流后关闭流
            using (Stream responsestream = request.GetRequestStream())
            {
                // 使用using语句，确保在写入完请求流后关闭流
                using (StreamWriter writer = new StreamWriter(responsestream, Encoding.UTF8))
                {
                    // 将DataStr写入请求流中
                    writer.Write(DataStr);
                    // 刷新请求流
                    writer.Flush();
                }
            }
            // 发送请求，并获取响应
            HttpWebResponse response = (HttpWebResponse)request.GetResponse();
            // 将响应的Cookie赋值给CookieContainer对象
            response.Cookies = cookies.GetCookies(response.ResponseUri);
            // 使用using语句，确保在读取完响应流后关闭流
            using (Stream responseStream = response.GetResponseStream())
            {
                // 使用using语句，确保在读取完响应流后关闭流
                using (StreamReader responseReader = new StreamReader(responseStream))
                {
                    // 读取响应流中的内容，并存储到retStr变量中
                    retStr = responseReader.ReadToEnd();
                }
            }
            // 关闭响应
            response.Close();
            // 返回结果
            return retStr;
        }

    }
}
