#include  <TradeApp\Controllers\TradeCommandController.mqh>
#include  <TradeApp\Test\TradeCommandTest\FakeHttpClient.mqh>
#include  <TradeApp\Test\TradeCommandTest\SeedData.mqh>
#include  <JAson.mqh>
class ControllerTest{
   private:
      TradeCommandController* m_controller;
      FakeHttpClient*             m_httpClient;
      TradeCommandQueue*      m_tradeCmdQueue;
      TradeCommandStatusQueue* m_tradeCmdStatusQueue;
      CJAVal*                  m_root;
   public:
      ControllerTest(){
         m_httpClient =new FakeHttpClient("",3000);
         m_tradeCmdQueue=new TradeCommandQueue();
         m_tradeCmdStatusQueue =new TradeCommandStatusQueue();

         m_controller =new TradeCommandController(m_httpClient,m_tradeCmdQueue,m_tradeCmdStatusQueue,200);
      }
      ~ControllerTest(){
         delete m_httpClient;
         delete m_tradeCmdQueue;
         delete m_tradeCmdStatusQueue;
         delete m_root;
         delete m_controller;
         m_httpClient = NULL;
         m_tradeCmdQueue= NULL;
         m_tradeCmdStatusQueue=NULL;
         m_root             = NULL;
         m_controller = NULL;
      }
      void Test(){
         string data =TradeCommandSeed::GetTradeCommands();
         m_httpClient.SetData(data);
         m_controller.Onexecute();
         int cmdCount = m_tradeCmdQueue.Count();
         int statusCount= m_tradeCmdStatusQueue.Count();
         Print("StatusCount"+statusCount);
         Print("Trade Command Count" +cmdCount);
      }
};