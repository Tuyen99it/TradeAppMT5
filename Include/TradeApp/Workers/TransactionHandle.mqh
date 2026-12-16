//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include  <TradeApp\Infrastructure\Queries\TradeCommandQueue.mqh>
#include  <TradeApp\Infrastructure\Queries\TradeCommandStatusQueue.mqh>
#include  <TradeApp\Infrastructure\Storages\OpenTradeCommandStorage.mqh>
#include  <TradeApp\Infrastructure\Storages\OrderTradeCommandStorage.mqh>
#include  <TradeApp\Application\Interfaces\IWorker.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class TradeCommandHandle:public IWorker
  {
private:
   TradeCommandQueue*                m_tradeCmdQueue;
   TradeCommandStatusQueue*          m_tradeCmdStatusQueue;
   TradeCommandService*              m_tradeCmdService;
   OpenTradeCommandStorage*          m_openTradeCommandStorage;
   OrderTradeCommandStorage*         m_orderTradeCommandStorage;
   ulong                             LastUpdate;
public:
                     TradeCommandHandle(TradeCommandQueue &tradeCmdQueue,TradeCommandStatusQueue &tradeCmdStatusQueue,TradeCommandService &tradeCmdService, OpenTradeCommandStorage &openTradeCmdStorage, OrderTradeCommandStorage &ordertradeCommandStorage)
     {
      m_tradeCmdQueue                  =&tradeCmdQueue;
      m_tradeCmdStatusQueue            =&tradeCmdStatusQueue;
      m_tradeCmdService                =&tradeCmdService;
      m_openTradeCommandStorage        =&openTradeCmdStorage;
      m_orderTradeCommandStorage       =&ordertradeCommandStorage;
      LastUpdate                       =0;
     }
   void              Onitial();
   void              Ontimer(ulong milisecondInterval)
     {
      // check timer
      if(GetTickCount64()-LastUpdate<milisecondInterval)
         return;
      Onexecute();
      LastUpdate=GetTickCount();

     }
   void              Onexecute()
     {
      TradeCommandModel model;
      if(!m_tradeCmdQueue.Dequeue(model))
        {
         Logger::Error("TradeCommandHandle","Can not execute onexecute due to can not Dequeue");
         return;
        }
      // router trade command
      switch(model.Type)
        {
         case CREATE:
           {
            if(!m_tradeCmdService.CreateTradeCommand(model))
              {
               Logger::Error("TradeCommandHandle","Can not execuate command because Server error");
               // create trade command status
               TradeCommandStatusModel status =CreateTradeCommandStatus(model.Id,ERROR,"Can not execuate command because Server error");
               m_tradeCmdStatusQueue.Enqueue(status);
               break;
              }
            // update trade command
            switch(model.CurrentStatus)
              {
               case OPEN:
                 {
                  TradeCommandStatusModel status = CreateTradeCommandStatus(model.Id,OPEN,"Trade Command is opened");
                  UpdateTradeCommandByDealTicket(model.DealTicket,model);
                  m_openTradeCommandStorage.Add(model);
                  m_tradeCmdStatusQueue.Enqueue(status);
                  // update transaction status
                  break;
                 }
               case ORDER:
                 {
                  TradeCommandStatusModel status = CreateTradeCommandStatus(model.Id,ORDER,"Trade Command is opened");
                  m_orderTradeCommandStorage.Add(model);
                  m_tradeCmdStatusQueue.Enqueue(status);
                  break;
                 }
               default:
                  break;
              }
            break;
           }
         case CLOSE_POSITION:
           {
            if(!m_tradeCmdService.CloseTradeCommand(model))
              {
               Logger::Error("TradeCommandHandle","Can not execuate command because Server error");
               // create trade command status
               TradeCommandStatusModel status =CreateTradeCommandStatus(model.Id,ERROR,"Can not execuate command because Server error");
               m_tradeCmdStatusQueue.Enqueue(status);
               break;
              }
            TradeCommandStatusModel status = CreateTradeCommandStatus(model.Id,CLOSED,"Trade Command is closed");
            m_openTradeCommandStorage.Delete(model);
            m_tradeCmdStatusQueue.Enqueue(status);
            break;
           }
         case PARTIAL_CLOSE_POSITION:
           {
            if(!m_tradeCmdService.PartialCloseTradeCommand(model))
              {
               Logger::Error("TradeCommandHandle","Can not execuate command because Server error");
               // create trade command status
               TradeCommandStatusModel status =CreateTradeCommandStatus(model.Id,ERROR,"Can not execuate command because Server error");
               m_tradeCmdStatusQueue.Enqueue(status);
               break;
              }
            TradeCommandStatusModel status = CreateTradeCommandStatus(model.Id,PARTIAL_CLOSED,"Trade Command is closed");
            UpdateTradeCommandByDealTicket(model.DealTicket,model);
            m_openTradeCommandStorage.Delete(model);
            m_tradeCmdStatusQueue.Enqueue(status);
            break;
           }
         case CANCEL:
           {
            if(!m_tradeCmdService.CancelTradeCommand(model))
              {
               Logger::Error("TradeCommandHandle","Can not execuate command because Server error");
               // create trade command status
               TradeCommandStatusModel status =CreateTradeCommandStatus(model.Id,ERROR,"Can not execuate command because Server error");
               m_tradeCmdStatusQueue.Enqueue(status);
               break;
              }
            TradeCommandStatusModel status = CreateTradeCommandStatus(model.Id,CANCELED,"Trade Command is closed");
            m_orderTradeCommandStorage.Delete(model);
            m_tradeCmdStatusQueue.Enqueue(status);
            break;
           }
         default:
            break;


        }

     }
private:
   TradeCommandStatusModel CreateTradeCommandStatus(string id,TradeCommandStatus status,string message)
     {
      TradeCommandStatusModel tradeStatus;
      tradeStatus.Id=id;
      tradeStatus.Status=status;
      tradeStatus.Time  =TimeCurrent();
      tradeStatus.Message=message;
      return tradeStatus;
     }
   void              UpdateTradeCommandByDealTicket(ulong dealTicket, TradeCommandModel &model)
     {
      //
      if(HistoryDealSelect(model.DealTicket))
         return ;
      ulong positionTicket= HistoryDealGetInteger(model.DealTicket,DEAL_POSITION_ID);
      model.Volume=PositionGetDouble(POSITION_VOLUME);
      model.TakeProfit=PositionGetDouble(POSITION_TP);
      model.StopLoss=PositionGetDouble(POSITION_SL);
      model.Entry =PositionGetDouble(POSITION_PRICE_OPEN);

     }

  };
//+------------------------------------------------------------------+
