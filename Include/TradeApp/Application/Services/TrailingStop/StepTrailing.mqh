#include  <TradeApp\Domain\models\TradeCommandmodel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class StepTrailing:public ITrailingStopLoss{
   private:

      TradeCommandService* m_tradeCmdService;
   public:
      StepTrailing(TradeCommandService &tradeCmdService){
         m_tradeCmdService=&tradeCmdService;

      }
      TrailMode GetType(){
         return TrailMode::STEP;
      }
      bool Execute(TradeCommandModel &model){
         Logger::Info("StepTrailing","Come to Execute");
         if(model.Trailing.Trail!=TrailMode::STEP){
            Logger::Error("StepTrailing","Trailing mode is not suitable. Trail: "+EnumToString(model.Trailing.Trail));
            return false;
         }
         if(model.Side!=ORDER_TYPE_BUY&&model.Side!=ORDER_TYPE_SELL){
            Logger::Info("StepTrailing","model Side is not suitable. Trade Side: "+EnumToString(model.Side));
            return false;
         }
         else if(model.Side==ORDER_TYPE_BUY){
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            if(ticketSize==0)
            {
               Logger::Info("StepTrailing","Can not get ticksize. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            double startPrice = model.Trailing.Step.StartPoint*ticketSize;
            double stepPrice = model.Trailing.Step.StepPoint*ticketSize;
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            if(currentPrice==0)
            {
               Logger::Info("StepTrailing","Can not get current price. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            if(currentPrice>=model.Entry + model.Trailing.Step.Count*startPrice)
            {
               model.StopLoss= model.Entry +  model.Trailing.Step.Count*stepPrice;
               model.Trailing.Step.Count++;
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("TrailingService","Can not update open trade command");
                  return false;
               }
               Logger::Info("TrailingService","Update open trade command successfully");
            }
             return true;
            
         }
         else {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            if(ticketSize==0)
            {
               Logger::Info("StepTrailing","Can not get ticksize. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            double startPrice = model.Trailing.Step.StartPoint*ticketSize;
            double stepPrice = model.Trailing.Step.StepPoint*ticketSize;
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
            if(currentPrice==0)
            {
               Logger::Info("StepTrailing","Can not get current price. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            if(currentPrice>=model.Entry + model.Trailing.Step.Count*startPrice)
            {
               model.StopLoss= model.Entry +  model.Trailing.Step.Count*stepPrice;
               model.Trailing.Step.Count++;
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("StepTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("StepTrailing","Update open trade command successfully");
            }
             return true;
           
         }
        
      }
      
};