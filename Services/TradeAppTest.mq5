#include  <TradeApp\Application.mqh>
#include  <TradeApp\Infrastructure\Queries\TradeCommandQueue.mqh>
#include  <TradeApp\Infrastructure\Queries\TradeCommandStatusQueue.mqh>
#include  <TradeApp\Infrastructure\Queries\TradeTransactionQueue.mqh>
#include  <TradeApp\Infrastructure\Storages\OrderTradeCommandStorage.mqh>
#include  <TradeApp\Infrastructure\Storages\OpenTradeCommandStorage.mqh>

#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Services\TrailingStop\BreakEventTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingStop\FixedTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingStop\StepTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingStop\AtrTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingStop\MaTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingStop\SwingTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingStop\TpLevelTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingStop\SarTrailing.mqh>
#include  <TradeApp\Application\Services\TrailingService.mqh>


#include  <TradeApp\Controllers\TradeCommandController.mqh>
#include  <TradeApp\Controllers\TradeCommandStatusController.mqh>
#include  <TradeApp\Controllers\TradeTransactionController.mqh>

#include  <TradeApp\Workers\TradeCommandHandle.mqh>
#include  <TradeApp\Workers\OrderTradeCommandHandle.mqh>
#include  <TradeApp\Workers\OpenTradeCommandHandle.mqh>
#include  <TradeApp\Workers\TrailingHandle.mqh>
#include  <TradeApp\Test\Http\FakeHttpClient.mqh>

Application* m_app;

// httpClient
IHttpClient* m_httpClient;

// Queues
TradeCommandQueue* m_tradeCmdQueue;
TradeCommandStatusQueue* m_tradeCmdStatusQueue;
TradeTransactionQueue* m_tradeTransactionQueue;

// Storage
OrderTradeCommandStorage* m_orderTradeCmdStorage;
OpenTradeCommandStorage* m_openTradeCmdStorage;

// Services
TradeCommandService* m_tradeCmdService;
CTrade*            m_trade;
TrailingService* m_trailingService;
// Controllers
IController* m_tradeCmdController;
IController* m_tradeCmdStatusController;
IController* m_tradeTransactionController;
// Workers

TradeCommandHandle* m_tradeCommandHandle;
OrderTradeCommandHandle* m_orderTradeCmdHandle;
OpenTradeCommandHandle* m_openTradeCmdHandle;
TrailingHandle* m_trailingHandle;
void OnStart(){
   Print("Cone start");
   Initialize();
   
   Print("Passed Trade Command Controller ");
   
   Configuration();
   DeInitilize();


   
}
void Initialize(){
   // create
   // http
   m_httpClient = new FakeHttpClient("http://localhost:3000",3000);
   // queueu
   m_tradeCmdQueue = new TradeCommandQueue;
   m_tradeCmdStatusQueue = new TradeCommandStatusQueue;
   m_tradeTransactionQueue = new TradeTransactionQueue;
   
   // storage
   m_orderTradeCmdStorage = new OrderTradeCommandStorage;
   m_openTradeCmdStorage = new OpenTradeCommandStorage;
   
   // services
   m_trade = new CTrade();
   m_tradeCmdService = new TradeCommandService(m_trade);
   m_trailingService= new TrailingService(); 
   // trailing service
   m_trailingService.Add(new BreakEventTrailing(m_tradeCmdService));
   m_trailingService.Add(new FixedTrailing(m_tradeCmdService));
   m_trailingService.Add(new StepTrailing(m_tradeCmdService));
   m_trailingService.Add(new AtrTrailing(m_tradeCmdService));
   m_trailingService.Add(new MaTrailing(m_tradeCmdService));
   m_trailingService.Add(new SwingTrailing(m_tradeCmdService));
   m_trailingService.Add(new TpLevelTrailing(m_tradeCmdService));
   m_trailingService.Add(new SarTrailing(m_tradeCmdService));
   
   // controllers
   m_tradeCmdController =new TradeCommandController(m_httpClient,m_tradeCmdQueue,m_tradeCmdStatusQueue,1000);
   m_tradeCmdStatusController= new TradeCommandStatusController(m_httpClient,m_tradeCmdStatusQueue,1000);
   
   // workers
   m_tradeCommandHandle = new TradeCommandHandle(m_tradeCmdQueue,m_tradeCmdStatusQueue,m_tradeCmdService,m_openTradeCmdStorage,m_orderTradeCmdStorage,1000);
   m_orderTradeCmdHandle=new OrderTradeCommandHandle(m_orderTradeCmdStorage,m_openTradeCmdStorage);
   m_openTradeCmdHandle= new OpenTradeCommandHandle(m_openTradeCmdStorage);
   m_trailingHandle = new TrailingHandle(m_tradeCmdStatusQueue,m_openTradeCmdStorage,m_trailingService,1000);
   Print("Passed Initialize");

}
void Configuration(){
   m_app =new Application();
   m_app.AddController(m_tradeCmdController);
   m_app.AddController(m_tradeCmdStatusController);
   m_app.AddWorker(m_tradeCommandHandle);
   m_app.AddWorker(m_orderTradeCmdHandle);
   m_app.AddWorker(m_openTradeCmdHandle);
   m_app.AddWorker(m_trailingHandle);
   m_app.SetIsRun();
   m_app.Run();
   Print("Passed Config, App is running");
}
void TrailingConfig(){
   
}
void Stop(){
   m_app.Stop();
}
void DeInitilize(){
   delete m_httpClient;
   // queueu
   delete m_tradeCmdQueue;
   delete m_tradeCmdStatusQueue;
   delete m_tradeTransactionQueue;
   
   // storage
   delete m_orderTradeCmdStorage;
   delete m_openTradeCmdStorage;
   
   // services
   delete m_trade ;
   delete m_tradeCmdService;
   delete m_trailingService;
   
   // controllers
   delete m_tradeCmdController ;
   delete m_tradeCmdStatusController;
   
   // workers
   delete m_tradeCommandHandle ;
   delete m_orderTradeCmdHandle;
   delete m_openTradeCmdHandle;
   delete m_trailingHandle ;
   delete m_app;
   
     m_httpClient=NULL;
   // queueu
    m_tradeCmdQueue=NULL;
    m_tradeCmdStatusQueue=NULL;
    m_tradeTransactionQueue=NULL;
   
   // storage
    m_orderTradeCmdStorage=NULL;
    m_openTradeCmdStorage=NULL;
   
   // services
    m_trade =NULL;
    m_tradeCmdService=NULL;
    m_trailingService=NULL;
   
   // controllers
    m_tradeCmdController =NULL;
    m_tradeCmdStatusController=NULL;
   
   // workers
    m_tradeCommandHandle =NULL;
    m_orderTradeCmdHandle=NULL;
    m_openTradeCmdHandle=NULL;
    m_trailingHandle =NULL;
    m_app =NULL;


}