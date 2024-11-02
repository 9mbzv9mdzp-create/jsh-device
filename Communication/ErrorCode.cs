namespace Communication
{
    public static class ErrorCode
    {
        /// <summary>
        /// 成功
        /// </summary>
        public const int SUCCESS = 100;
        /// <summary>
        /// 报警
        /// </summary>
        public const int ALARM = 101;
        #region 扫码枪错误代码

        /// <summary>
        /// 扫码枪连接错误
        /// </summary>
        public const int SCANNER_CONNECT_ERROR = 1001;
        /// <summary>
        /// 扫码枪重连
        /// </summary>
        public const int SCANNER_RECONNECT = 1002;


        #endregion


        #region 通用错误代码
        /// <summary>
        /// 系统内部错误
        /// </summary>
        public const int SYSTEM_ERROR = 4001;
        /// <summary>
        /// WCS数据库连接错误
        /// </summary>
        public const int WCSDB_CONNECT_ERROR = 4002;
        /// <summary>
        /// 配置错误
        /// </summary>
        public const int CONFIG_ERROR = 4003;
        /// <summary>
        /// 写入PLC失败
        /// </summary>
        public const int WCS_WRITE_PLC_FAIL = 4003;
        /// <summary>
        /// 写入数据库失败
        /// </summary>
        public const int WCS_WRITE_DB_FAIL = 4004;

        /// <summary>
        /// 配置文件丢失
        /// </summary>
        public const int CONFIG_FILE_MISSING = 4005;

        /// <summary>
        /// ping 超时或者无法ping通，检查网络连接！
        /// </summary>
        public const int PING_FAIL = 4006;
        /// <summary>
        /// wms返回错误
        /// </summary>
        public const int WMS_RETURN_FAIL = 4007;

        /// <summary>
        /// WMS返回空信息
        /// </summary>
        public const int WMS_RETURN_NULL = 4008;
        #endregion
        #region RGV错误代码
        /// <summary>
        /// RGV任务不匹配错误
        /// </summary>
        public const int RGV_MISSION_UNEQUAL = 5001;

        /// <summary>
        /// RGVPLC连接错误
        /// </summary>
        public const int RGVPLC_CONNECT_ERROR = 5002;
        /// <summary>
        /// RGV报警
        /// </summary>
        public const int RGV_ALARM = 5003;

        /// <summary>
        /// RGV货叉感应有料但是无托盘条码
        /// </summary>
        public const int RGV_LOADSENSOR_NO_TRAYCODE = 5004;
        #endregion





    }
}
