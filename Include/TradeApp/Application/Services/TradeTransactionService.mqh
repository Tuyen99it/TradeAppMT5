#include <TradeApp\Domain\Models\OrderModel.mqh>
#include <TradeApp\Domain\Models\PositionModel.mqh>
#include <TradeApp\Domain\Models\DealModel.mqh>
#include <TradeApp\Domain\Models\TradeTransactionModel.mqh>
#include <TradeApp\Application\DTOs\TradeTransactionDto.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class TradeTransactionService
{
   private:
      int m_MaxQueueSize;
      int m_head;
      int m_tail;
      int count;
      TradeTransactionModel m_items[];
      TradeTransactionService( int maxQueueSize=256){
         m_MaxQueueSize=maxQueueSize;
         ArrayResize(m_items,m_MaxQueueSize);
      }
      ~TradeTransactionService(){
         ArrayResize(m_items,0);
      }
    public:
      bool Enqueue(TradeTransactionModel &tradeTransaction){
         if(count>=m_MaxQueueSize){
            Logger::Error("TradeTransactionService","Can not enqueue trade transaction due to queue out of range");
            return false;
         }
         TradeTransactionModel transaction =tradeTransaction;
         m_items[m_tail]=transaction;
         m_tail=(m_tail+1)%m_MaxQueueSize;
         count ++;
         return true;
      }
      bool Dequeue (TradeTransactionModel &tradeTransaction){
         if(count<=0){
            Logger::Error("TradeTransactionService","Can not dequeue trade transaction due to queue is empty");
            return false;
         }
         TradeTransactionModel transaction =tradeTransaction;
         transaction=m_items[m_head];
         m_head=(m_head+1)%m_MaxQueueSize;
         count--;
         return true;
      }
      bool ConvertToModel(MqlTradeTransaction &mqlTransaction, MqlTradeRequest &mqlRequest, MqlTradeResult &mqlResult, TradeTransactionModel &model){
        switch(mqlTransaction.type){
           case TRADE_TRANSACTION_ORDER_ADD:{
            return true;
           }
           case TRADE_TRANSACTION_ORDER_UPDATE:{
            return true;
           }
           case TRADE_TRANSACTION_ORDER_DELETE:{
            return true;
           }
           case TRADE_TRANSACTION_DEAL_ADD:{
            return true;
           }
           case TRADE_TRANSACTION_DEAL_UPDATE:{
            return true;
           }
           case TRADE_TRANSACTION_DEAL_DELETE:{
            return true;
           }
           case TRADE_TRANSACTION_HISTORY_ADD:{
            return true;
           }
           case TRADE_TRANSACTION_HISTORY_UPDATE:{
            return true;
           }
           case TRADE_TRANSACTION_HISTORY_DELETE:{
            return true;
           }
           case TRADE_TRANSACTION_POSITION:{
            return true;
           }
           default:
            return true;
        }
         return true;
      }
      
   private:
      bool TradeTransactionOrderAdd(MqlTradeTransaction &tradeTransaction, MqlTradeRequest &request, MqlTradeResult &result, TradeTransactionModel &model  ){
         if(tradeTransaction.type!=TRADE_TRANSACTION_ORDER_ADD){
            Logger::Error("TradeTransactionService","Can not execute Add Order due to  trade transaction type is not suitable");
            return false;
         }
         TradeTransactionModel tempModel;
         tempModel.Id= result.comment;
         tempModel.Type=tradeTransaction.type;
         tempModel.Status=CreateTradeCommandStatusModel(result.comment,TradeCommandStatus::ORDER,tradeTransaction.time_type,"Order is created");
         model=tempModel;
         return true;
      }
      bool TradeTransactionOrderUpdate(MqlTradeTransaction &tradeTransaction, MqlTradeRequest &request, MqlTradeResult &result, TradeTransactionModel &model  ){
         if(tradeTransaction.type!=TRADE_TRANSACTION_ORDER_UPDATE){
            Logger::Error("TradeTransactionService","Can not execute update Order due to  trade transaction type is not suitable");
            return false;
         }
         TradeTransactionModel tempModel;
         tempModel.Id= result.comment;
         tempModel.Type=tradeTransaction.type;
         tempModel.Status=CreateTradeCommandStatusModel(result.comment,TradeCommandStatus::ORDER,tradeTransaction.time_type,"Order is changed");
         model=tempModel;
         return true;
      }
      TradeCommandStatusModel CreateTradeCommandStatusModel(string id, TradeCommandStatus status, datetime time, string comment){
         TradeCommandStatusModel model;
         model.Id=id;
         model.Status=status;
         model.Time=time;
         model.Message=comment;
         return model;
      }
      
};