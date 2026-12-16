#include  <TradeApp\Infrastructure\Queries\TradeCommandQueue.mqh>
#include  <TradeApp\Infrastructure\Queries\TradeCommandStatusQueue.mqh>
#include  <TradeApp\Infrastructure\Storages\OpenTradeCommandStorage.mqh>
#include  <TradeApp\Infrastructure\Storages\OrderTradeCommandStorage.mqh>
#include  <TradeApp\Application\Interfaces\IWorker.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>

class TradeCommandHandle:public IWorker{
   private:
      TradeCommandQueue*                m_tradeCmdQueue;
      TradeCommandStatusQueue*          m_tradeCmdStatusQueue;
      TradeCommandService*              m_tradeCmdService;
      OpenTradeCommandStorage*          m_openTradeCommandStorage;
      OrderTradeCommandStorage*         m_orderTradeCommandStorage;
      ulong                             LastUpdate;
      ulong                             m_interval;
   public:
      TradeCommandHandle(TradeCommandQueue &tradeCmdQueue,TradeCommandStatusQueue &tradeCmdStatusQueue,TradeCommandService &tradeCmdService, OpenTradeCommandStorage &openTradeCmdStorage, OrderTradeCommandStorage &ordertradeCommandStorage,ulong interval){
         m_tradeCmdQueue                  =&tradeCmdQueue;
         m_tradeCmdStatusQueue            =&tradeCmdStatusQueue;
         m_tradeCmdService                =&tradeCmdService;
         m_openTradeCommandStorage        =&openTradeCmdStorage;
         m_orderTradeCommandStorage       =&ordertradeCommandStorage;
         LastUpdate                       =0;
         m_interval                       =interval;
      }
      void  Oninitial(){
      }
      void Ontimer(){
            // check timer
            if(GetTickCount64()-LastUpdate<m_interval) return;
            Onexecute();
            LastUpdate=GetTickCount();
            
         }
      void Onexecute(){
         Logger::Info("TradeCommandHandle","Come to Trade Command Handle");
         if(m_tradeCmdQueue.Count()<=0){
            Logger::Info("TradeCommandHandle","Trade Command Queue empty");
            return;
         }
         TradeCommandModel model;
         if(!m_tradeCmdQueue.Dequeue(model)){
            Logger::Error("TradeCommandHandle","Can not execute onexecute due to can not Dequeue. Id: "+model.Id );
            return;
         }
         // router trade command
         switch(model.Type){
            case CREATE:{
               if(!m_tradeCmdService.CreateTradeCommand(model)){
                  Logger::Error("TradeCommandHandle","Can not execuate command because Server error. Error code:"+IntegerToString(GetLastError())+".ID: "+model.Id);
                  // create trade command status
                  TradeCommandStatusModel status =CreateTradeCommandStatus(model.Id,ERROR,"Can not execuate command because Server error");
                  if(!m_tradeCmdStatusQueue.Enqueue(status)){
                     Logger::Error("TradeCommandHandle","Add status to status queue error");
                  }
                  else{
                     Logger::Info("TradeCommandHandle","Add status to status queue success");
                     
                  }
                  break;
               }
               Logger::Info("TradeCommandHandle","CreatedTradeCommand sucessfully");
               Logger::Info("TradeCommandHandle","CurrentStatus: "+EnumToString(model.CurrentStatus));
               Logger::Info("TradeCommandHandle","DealId:"+IntegerToString(model.DealTicket));
               Logger::Info("TradeCommandHandle","OrderId: "+IntegerToString(model.OrderTicket));
               Logger::Info("TradeCommandHandle","PositionId: "+IntegerToString(model.PositionTicket));
               // update trade command
               if(model.CurrentStatus!=TradeCommandStatus::OPEN&&model.CurrentStatus!=TradeCommandStatus::ORDER){
                   Logger::Error("Trade Command Handle","Can not update trade command current status due to Current status not update");
                   return;
               }
               if(model.CurrentStatus==OPEN)
               {
                     TradeCommandStatusModel status = CreateTradeCommandStatus(model.Id,OPEN,"Trade Command is opened");
                     //UpdateTradeCommandByDealTicket(model.DealTicket,model);
                     if(!m_openTradeCommandStorage.Add(model)){   
                        Logger::Error("TradeCommandHandle","Can not add trade command to open storage");
                        return;
                     }
                     
                     if(!m_tradeCmdStatusQueue.Enqueue(status)){
                        Logger::Error("TradeCommandHandle","Can not add trade command status to trade command status queue");
                        return;
                     }
                      Logger::Info("TradeCommandHandle","Update to openTrade Command success");
                      int count =m_openTradeCommandStorage.GetSize();
                      Logger::Info("TradeCommandHandle","Openning position: "+ IntegerToString(count));
                     // update transaction status
                     return;
               }
               if(model.CurrentStatus==ORDER){
               
                     TradeCommandStatusModel status = CreateTradeCommandStatus(model.Id,ORDER,"Trade Command is opened");
                     //UpdateTradeCommandByDealTicket(model.DealTicket,model);
                     if(!m_orderTradeCommandStorage.Add(model)){   
                        Logger::Error("TradeCommandHandle","Can not add trade command to open storage");
                        return;
                     }
                     if(!m_tradeCmdStatusQueue.Enqueue(status)){
                        Logger::Error("TradeCommandHandle","Can not add trade command status to trade command status queue");
                        return;
                     }
                     Logger::Info("TradeCommandHandle","Update to OrderTrade Command success");
                     return;
               }
               break;

            }
            case CLOSE_POSITION:{
               if(!m_tradeCmdService.CloseTradeCommand(model)){
                  Logger::Error("TradeCommandHandle","Can not execuate command because Server error" );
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
            case PARTIAL_CLOSE_POSITION:{
               if(!m_tradeCmdService.PartialCloseTradeCommand(model)){
                  Logger::Error("TradeCommandHandle","Can not execuate command because Server error" );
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
            case CANCEL:{
               if(!m_tradeCmdService.CancelTradeCommand(model)){
                  Logger::Error("TradeCommandHandle","Can not execuate command because Server error" );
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
            default: break;
               
            
         }
        Logger::Info("TradeCommandHandle","Passed to Trade Command Handle"); 
      }
   private:
      TradeCommandStatusModel CreateTradeCommandStatus(string id,TradeCommandStatus status,string message){
         TradeCommandStatusModel tradeStatus;
         tradeStatus.Id=id;
         tradeStatus.Status=status;
         tradeStatus.Time  =TimeCurrent();
         tradeStatus.Message=message;
         return tradeStatus;
      }
      void UpdateTradeCommandByDealTicket(ulong dealTicket, TradeCommandModel &model){
         //
         if(HistoryDealSelect(model.DealTicket)) return ;
         ulong positionTicket= HistoryDealGetInteger(model.DealTicket,DEAL_POSITION_ID);
         model.Volume=PositionGetDouble(POSITION_VOLUME);
         model.TakeProfit=PositionGetDouble(POSITION_TP);
         model.StopLoss=PositionGetDouble(POSITION_SL);
         model.Entry =PositionGetDouble(POSITION_PRICE_OPEN);

      }
      
};