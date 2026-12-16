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
         // Validate order trade command
         int openSize =m_openTradeCommand.Count();
         for(int i=0;i<openSize;i++){
            TradeCommandModel tradeCommand;
            if(!m_openTradeCommand.GetByIndex(i,tradeCommand)) continue;
            // check in order
            if(PositionSelect(tradeCommand.PositionTicket)) continue;
            // if order is executed
            //delete current order
            if(!m_openTradeCommand.Delete(tradeCommand)){
               Logger::Error("Open TradeCommand Handle","Can not delete trade command");
               break;
            }
            
         }
      
      }
};