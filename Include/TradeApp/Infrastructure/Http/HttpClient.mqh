#include  <TradeApp\Application\Interfaces\IHttpClient.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class HttpClient:public IHttpClient{
   private:
      string Method;
      string BaseUrl;
      string Headers;
      int Timeout;
      char Data[];
      char Result[];
      string ResultHeaders;
   public:
      HttpClient(string baseUrl, int timeout){
         BaseUrl=baseUrl;
         Timeout=timeout;
         Headers="Content-Type: application/json\r\n";
      }
      string GetMethod() {return Method;}
      string GetBaseUrl()  {return BaseUrl;}
      string GetHeaders() { return Headers;}   
      int    GetTimeout()  {return Timeout;}
      string GetDataString() { return CharArrayToString(Data);}
      string GetResult() {return CharArrayToString(Result);}
      void ClearData(){ ArrayResize(Data,0);}
      
      void AddHeader(string key,string value){
         string header= "\""+key+":"+value+"\r\n\"";
         Headers+=header;
      }
      int Get(string path, string query="",string data=""){
         if(path==""){
            Logger::Error("HttpClient","Can not execute get method because path is null");
            return -1;
         }
         query=(StringLen(query)<=0)?"?"+query:"";
         string url=BaseUrl+"/"+path+query;
         // convert data
         StringToCharArray(data,Data);
         Method="get";
         return WebRequest(Method,url,Headers,Timeout,Data,Result,ResultHeaders);
         
      }
      int Post(string path, string query="",string data=""){
         if(path==""){
            Logger::Error("HttpClient","Can not execute Post method because path is null");
            return -1;
         }
         query=(StringLen(query)<=0)?"?"+query:"";
         string url=BaseUrl+"/"+path+query;
         // convert data
         StringToCharArray(data,Data);
         Method="post";
         return WebRequest(Method,url,Headers,Timeout,Data,Result,ResultHeaders);
         
      }
      
};