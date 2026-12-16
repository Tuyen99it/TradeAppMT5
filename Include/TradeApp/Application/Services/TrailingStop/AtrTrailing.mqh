#include  <TradeApp\Domain\models\TradeCommandmodel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class AtrTrailing:public ITrailingStopLoss{
   private:
      TradeCommandService* m_tradeCmdService;
   public:
      AtrTrailing(TradeCommandService &tradeCmdService){
         m_tradeCmdService=&tradeCmdService;
      }
      TrailMode GetType(){
         return TrailMode::ATR;
      }
      bool Execute(TradeCommandModel &model){
         Logger::Info("AtrTrailing","Come to Execute");
         if(model.Trailing.Trail!=TrailMode::ATR){
            Logger::Error("AtrTrailing","Trailing mode is not suitable. Trail: "+EnumToString(model.Trailing.Trail));
            return false;
         }
         if(TimeCurrent()-model.Trailing.Atr.LastTimeUpdate<PeriodSeconds(model.Trailing.Atr.TimeFrame)){
            Logger::Info("AtrTrailing","Time is small than interval ");
            return true;
         }
         if(model.Side!=ORDER_TYPE_BUY&&model.Side!=ORDER_TYPE_SELL){
            Logger::Info("AtrTrailing","model Side is not suitable. Trade Side: "+EnumToString(model.Side));
            return false;
         }
         else if(model.Side==ORDER_TYPE_BUY){
            double atrValue=iATR(model.SymbolName,model.Trailing.Atr.TimeFrame,model.Trailing.Atr.AtrPeriod);
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            if(currentPrice==0)
            {
               Logger::Info("AtrTrailing","Can not get current price. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            if(currentPrice<=atrValue+model.Entry)
            {
               model.StopLoss= model.Entry + atrValue;
               model.Trailing.Atr.LastTimeUpdate=TimeCurrent();
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("AtrTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("AtrTrailing","Update open trade command successfully");
            }
             return true;
            
         }
         else {
            double atrValue=iATR(model.SymbolName,model.Trailing.Atr.TimeFrame,model.Trailing.Atr.AtrPeriod);
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
            if(currentPrice==0)
            {
               Logger::Info("AtrTrailing","Can not get current price. Error code: "+IntegerToString(GetLastError()));
               return false;
            }
            if(currentPrice>=atrValue+model.Entry)
            {
               model.StopLoss= model.Entry + atrValue;
               model.Trailing.Atr.LastTimeUpdate=TimeCurrent();
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("AtrTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("AtrTrailing","Update open trade command successfully");
            }
             return true;
         }
        
      }
      
};