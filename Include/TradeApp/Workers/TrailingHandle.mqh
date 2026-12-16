//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include  <TradeApp\Infrastructure\Queries\TradeCommandStatusQueue.mqh>
#include  <TradeApp\Infrastructure\Storages\OpenTradeCommandStorage.mqh>
#include  <TradeApp\Application\Services\TrailingService.mqh>
#include  <TradeApp\Application\Interfaces\IWorker.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class TrailingHandle:public IWorker
  {
private:
   TradeCommandStatusQueue*          m_tradeCmdStatusQueue;
   OpenTradeCommandStorage*          m_openTradeCommandStorage;
   TrailingService*                  m_trailingService;
   ulong                             LastUpdate;
   ulong                             m_interval;
public:
                     TrailingHandle(TradeCommandStatusQueue &tradeCmdStatusQueue,OpenTradeCommandStorage &openTradeCmdStorage, TrailingService &trailingService,ulong interval)
     {
      m_tradeCmdStatusQueue            =&tradeCmdStatusQueue;
      m_openTradeCommandStorage        =&openTradeCmdStorage;
      m_trailingService                =&trailingService;
      LastUpdate                       =0;
      m_interval                       = interval;
     }
   void Oninitial(){
   
   }

   void              Ontimer()
     {
      // check timer
      if(GetTickCount64()-LastUpdate<m_interval)
         return;
      Onexecute();
      LastUpdate=GetTickCount();

     }
   void              Onexecute()
     {
     Logger::Info("TrailingHandle","Come to Trailing Handle");
      int size = m_openTradeCommandStorage.GetSize();
      if(size<=0) {
         Logger::Info("TrailingHandle","There is no trailing object");
         return;
      }
      for(int i=0; i<size;i++)
        {
         TradeCommandModel model;
         if(!m_openTradeCommandStorage.GetByIndex(i,model)){
            Logger::Error("TrailingHandle","Can not get trade command model in open trade command storage");
            return ;
         }  
         if(!m_trailingService.Execute(model)){
            Logger::Error("TrailingHandle","Can not execuate trailing for Trade Command Id: "+model.Id);
            continue ;
         }
         if(!m_openTradeCommandStorage.UpdateByIndex(i,model)){
            Logger::Error("TrailingHandle","Can not update trade command model update execute");
            return ;
         }
         Logger::Info("TrailingHandle","Executed trailing model id"+model.Id);
        }

      Logger::Info("TrailingHandle","Passed to Trailing Handle");
     }
  };
//+------------------------------------------------------------------+
