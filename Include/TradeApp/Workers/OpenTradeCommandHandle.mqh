#include  <TradeApp\Infrastructure\Storages\OrderTradeCommandStorage.mqh>
#include  <TradeApp\Infrastructure\Storages\OpenTradeCommandStorage.mqh>
#include  <TradeApp\Application\Interfaces\IWorker.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
class OpenTradeCommandHandle:public IWorker{
   private:
      OpenTradeCommandStorage* m_openTradeCommand;
   public: 
      OpenTradeCommandHandle( OpenTradeCommandStorage& openTradeCommand){
         m_openTradeCommand = &openTradeCommand;
      }
      ~OpenTradeCommandHandle(){
         delete m_openTradeCommand;
         m_openTradeCommand =NULL;
      }
      void Oninitial(){
      
      }
      void Ontimer(){
      
      }
      void Onexecute(){
         Logger::Info("OpenTradeCommandHandle","Come to Open Trade Command Handle");
         // Validate open trade command
         int openSize =m_openTradeCommand.Count();
         Logger::Info("OpenTradeCommandHandle","Total Open: "+IntegerToString(openSize));
         if(openSize<=0){
            Logger::Info("OpenTradeCommandHandle","There is no data in open trade command storage");
            return;
         }
         
         for(int i=0;i<openSize;i++){
            TradeCommandModel tradeCommand;
            if(!m_openTradeCommand.GetByIndex(i,tradeCommand)){
               Logger::Error("OpenTradeCommandHandle","Can not get trade command by index");
               return;
            }
            if(tradeCommand.PositionTicket==0){
               if(tradeCommand.OrderTicket==0&&tradeCommand.DealTicket==0){
                  Logger::Error("OpenTradeCommandHandle","Error due to OrderId, DealId and PositionId are null" );
                  return;
               }
               else if(tradeCommand.DealTicket!=0){
                  Logger::Info("OpenTradeCommandHandle","DealId"+IntegerToString(tradeCommand.DealTicket) );
                  if(!HistoryDealSelect(tradeCommand.DealTicket))
                  {
                      Logger::Error("OpenTradeCommandHandle","Can not Select History Deal by DealId. Error code: "+IntegerToString(GetLastError()) );
                      return;
                  }
                  tradeCommand.PositionTicket=HistoryDealGetInteger(tradeCommand.DealTicket,DEAL_POSITION_ID);
                  if(tradeCommand.PositionTicket==0){
                      
                      Logger::Error("OpenTradeCommandHandle","Can not get PositionId. Error code: "+IntegerToString(GetLastError()) );
                      
                      return;
                  }
               }
               else{
                  Logger::Info("OpenTradeCommandHandle","DealId"+IntegerToString(tradeCommand.OrderTicket) );
                  if(!HistoryOrderSelect(tradeCommand.OrderTicket))
                  {
                      Logger::Error("OpenTradeCommandHandle","Can not Select History Order by Orderd. Error code: "+IntegerToString(GetLastError()) );
                      return;
                  }
                  tradeCommand.PositionTicket=HistoryOrderGetInteger(tradeCommand.OrderTicket,ORDER_POSITION_ID);
                  if(tradeCommand.PositionTicket==0){
                      Logger::Info("OpenTradeCommandHandle","OrderID "+IntegerToString(tradeCommand.OrderTicket) );
                      Logger::Error("OpenTradeCommandHandle","Can not get PositionId. Error code: "+IntegerToString(GetLastError()) );
                      return;
                  }
               }
               m_openTradeCommand.UpdateByIndex(i,tradeCommand);
            }
            // check in open
            if(!PositionSelectByTicket(tradeCommand.PositionTicket)){
               
               Logger::Error("OrderTradeCommandHandle","Can not select order by Position Id. Error code "+IntegerToString(GetLastError()));
               if(!m_openTradeCommand.DeleteByIndex(i)){
                  Logger::Error("OrderTradeCommandHandle","Can not delete trade command");
                  return;
               }
               return;
            }
         }
         Logger::Info("OpenTradeCommandHandle","Passed to Open Trade Command Handle");
      }
};