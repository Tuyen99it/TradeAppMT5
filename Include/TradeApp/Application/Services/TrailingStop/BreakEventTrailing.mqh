#include  <TradeApp\Domain\models\TradeCommandmodel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class BreakEventTrailing:public ITrailingStopLoss{
   private:

      TradeCommandService* m_tradeCmdService;
   public:
      BreakEventTrailing(TradeCommandService &tradeCmdService){
         m_tradeCmdService=&tradeCmdService;
      }
      TrailMode GetType(){
         return TrailMode::BREAKEVENT;
      }
      bool Execute(TradeCommandModel &model){
         Logger::Info("BreakEventTrailing","Come to Execute");
         if(model.Trailing.Trail!=TrailMode::BREAKEVENT){
            Logger::Error("BreakEventTrailing","Trailing mode is not suitable. Trail: "+EnumToString(model.Trailing.Trail));
            return false;
         }
         if(model.Side!=ORDER_TYPE_BUY&&model.Side!=ORDER_TYPE_SELL){
            Logger::Info("BreakEventTrailing","model Side is not suitable. Trade Side: "+EnumToString(model.Side));
            return false;
         }
         else if(model.Side==ORDER_TYPE_BUY){
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            if(currentPrice==0)
            {
               Logger::Info("BreakEventTrailing","Can not get current price. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            if(model.Trailing.BreakEvent.TrickPoint<=currentPrice)
            {
               model.StopLoss= model.Trailing.BreakEvent.LockProfitPoint;
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("TrailingService","Can not update open trade command");
                  return false;
               }
               // GetTradeCommandFromServer
               
               Logger::Info("TrailingService","Update open trade command successfully");
            }
             return true;
            
         }
         else {
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
            if(currentPrice==0)
            {
               Logger::Info("BreakEventTrailing","Can not get current price. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            if(model.Trailing.BreakEvent.TrickPoint>=currentPrice)
            {
               model.StopLoss= model.Trailing.BreakEvent.LockProfitPoint;
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("BreakEventTrailing","Can not update open trade command.Error code");
                  return false;
               }
               Logger::Info("BreakEventTrailing","Update open trade command successfully");
            }
            return true;
            
         }
        
      }
      
};