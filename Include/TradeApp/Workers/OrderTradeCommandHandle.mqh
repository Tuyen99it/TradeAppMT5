#include  <TradeApp\Infrastructure\Storages\OrderTradeCommandStorage.mqh>
#include  <TradeApp\Infrastructure\Storages\OpenTradeCommandStorage.mqh>
#include <TradeApp\Infrastructure\Queries\TradeCommandStatusQueue.mqh>
#include  <TradeApp\Application\Interfaces\IWorker.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
class OrderTradeCommandHandle:public IWorker{
   private:
      OrderTradeCommandStorage* m_orderTradeCommand;
      OpenTradeCommandStorage* m_openTradeCommand;
      TradeCommandStatusQueue* m_tradeCmdStatusQueue;
   public: 
      OrderTradeCommandHandle(OrderTradeCommandStorage& orderTradeCommand, OpenTradeCommandStorage& openTradeCommand, TradeCommandStatusQueue& tradeCmdStatusQueue){
         m_orderTradeCommand =&orderTradeCommand;
         m_openTradeCommand = &openTradeCommand;
         m_tradeCmdStatusQueue=&tradeCmdStatusQueue;
      }
      ~OrderTradeCommandHandle(){
         delete m_orderTradeCommand;
         m_orderTradeCommand =NULL;
      }
      void Oninitial(){
      
      }
      void Ontimer(){
      
      }
      void Onexecute(){
         Logger::Info("OrderTradeCommandHandle","Come to Order Trade Command Handle");
         // Validate order trade command
         int orderSize =m_orderTradeCommand.Count();
         Logger::Info("OrderTradeCommandHandle","Total Order: "+IntegerToString(orderSize));
         if(orderSize<=0){
             Logger::Info("OrderTradeCommandHandle","There is no existing order");
             return;
         }
        
         for(int i=0;i<orderSize;i++){
            TradeCommandModel tradeCommand;
            if(!m_orderTradeCommand.GetByIndex(i,tradeCommand)){
               Logger::Error("OrderTradeCommandHandle","Can not get trade command by index");
               return;
            }
            // check in order
            if(OrderSelect(tradeCommand.OrderTicket)){
               continue;  
            }
            Logger::Error("OrderTradeCommandHandle","Can not select order by orderId. Error code "+IntegerToString(GetLastError()));
            // Update tradecommand status
            
            if(!m_orderTradeCommand.Delete(tradeCommand)){
               Logger::Error("OrderTradeCommandHandle","Can not delete trade command");
               return;
            }
            if(tradeCommand.PositionTicket==0){
                tradeCommand.PositionTicket=HistoryOrderGetInteger(tradeCommand.OrderTicket,ORDER_POSITION_ID);
            }
  
            // exist if order is not execute
            if(!PositionSelectByTicket(tradeCommand.PositionTicket)){
               Logger::Error("OrderTradeCommandHandle","Can not select position by Positionticket. Error code "+IntegerToString(GetLastError()));
               return;
            }
            // update open trade command
            if(!m_openTradeCommand.Add(tradeCommand)){
               Logger::Error("OrderTradeCommand Handle","Can not add new trade command to open trade command storage");
               return;
            }
            // update trade command status
            
           
         }
         Logger::Info("OrderTradeCommandHandle","Passed to Order Trade Command Handle");
      
      }
};