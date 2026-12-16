#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class IHttpClient{
   public:
      virtual string GetMethod() = 0;
      virtual string GetBaseUrl() =0;
      virtual string GetHeaders() =0;
      virtual int    GetTimeout()  =0;
      virtual string GetDataString()  =0;
      virtual string GetResult() =0;
      virtual void   ClearData()=0;
      virtual void AddHeader(string key,string value)=0;
      virtual int Get(string path, string query="",string data="")=0;
        
      virtual int Post(string path, string query="",string data="") =0;
      
};