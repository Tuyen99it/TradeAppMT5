#include  <TradeApp\Application\Interfaces\IHttpClient.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
#include  <TradeApp\Test\TradeCommandTest\SeedData.mqh>
class FakeHttpClient:public IHttpClient{
   private:
      string Method;
      string BaseUrl;
      string Headers;
      int Timeout;
      char Data[];
      char Result[];
      string ResultHeaders;
      bool isRead;
   public:
      FakeHttpClient(string baseUrl, int timeout){
         BaseUrl=baseUrl;
         Timeout=timeout;
         Headers="Content-Type: application/json\r\n";
         isRead =false;
         
      }
      ~FakeHttpClient(){
      
      }
      string GetMethod() {return Method;}
      string GetBaseUrl() {return BaseUrl;}
      string GetHeaders() { return Headers;}   
      int    GetTimeout()  {return Timeout;}
      string GetDataString() { return CharArrayToString(Data);}
      string GetResult() {return CharArrayToString(Result);}
      void   ClearData() {ArrayResize(Data,0);}
      void AddHeader(string key,string value){
         string header= "\""+key+":"+value+"\r\n\"";
         Headers+=header;
      }
      int Get(string path, string query="",string data=""){
        if(isRead){
          StringToCharArray("",Data);
         return 204;
        }
        StringToCharArray(TradeCommandSeed::GetTradeCommands(),Data);
        Sleep(1000);
        isRead=true;
        return 200;
      }
      int Post(string path, string query="",string data=""){
         Logger::Info("FakeHttpClient","Post data to server success");
         Logger::Info("FakeHttpClient","PostData:"+data);
         Sleep(300);
        return 200;
         
      }
      void SetData(string data =""){
         StringToCharArray(data,Data);
      }

      
};