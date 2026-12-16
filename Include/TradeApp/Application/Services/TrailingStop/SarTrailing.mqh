#include  <TradeApp\Domain\models\TradeCommandmodel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class SarTrailing:public ITrailingStopLoss{
   private:
      TradeCommandService* m_tradeCmdService;
   public:
      SarTrailing(TradeCommandService &tradeCmdService){
         m_tradeCmdService=&tradeCmdService;
      }
      TrailMode GetType(){
         return TrailMode::PARABOLICSAR;
      }
      bool Execute(TradeCommandModel &model){
         Logger::Info("SarTrailing","Come to Execute");
         if(model.Trailing.Trail!=TrailMode::PARABOLICSAR){
            Logger::Error("SarTrailing","Trailing mode is not suitable. Trail: "+EnumToString(model.Trailing.Trail));
            return false;
         }
         if(TimeCurrent()-model.Trailing.ParabolicSar.LastTimeUpdate<PeriodSeconds(model.Trailing.ParabolicSar.TimeFrame)){
            Logger::Info("SarTrailing","Time is small than interval ");
            return true;
         }
         double sarPrice= CalculateSARPrice(model.SymbolName,model.Trailing.ParabolicSar.TimeFrame,model.Trailing.ParabolicSar.Step,model.Trailing.ParabolicSar.Maximum);
         if(sarPrice==0)
         {
            Logger::Error("SarTrailing","Can not calculate Sar price. Error code: "+IntegerToString(GetLastError()));
            return false;
         }
        
         if(model.Side!=ORDER_TYPE_BUY&&model.Side!=ORDER_TYPE_SELL){
            Logger::Info("SarTrailing","model Side is not suitable. Trade Side: "+EnumToString(model.Side));
            return false;
         }
         double ticketSize = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
         if(model.Side==ORDER_TYPE_BUY){
            double newSL=sarPrice-model.Trailing.ParabolicSar.OffsetPoint*ticketSize;
            if(model.StopLoss>newSL)
            {
               model.StopLoss=newSL;
               model.Trailing.ParabolicSar.LastTimeUpdate= TimeCurrent();
              if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("SarTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("SarTrailing","Update open trade command successfully");
            }
            return true;
            
         }
         else {
           double newSL=sarPrice-model.Trailing.ParabolicSar.OffsetPoint*ticketSize;
            if(model.StopLoss<newSL)
            {
               model.StopLoss=newSL;
               model.Trailing.ParabolicSar.LastTimeUpdate=TimeCurrent();
              if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("SarTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("SarTrailing","Update open trade command successfully");
            }
            return true;
         }
        
      }
   private:
     double            CalculateSARPrice(string symbol, ENUM_TIMEFRAMES timeframe,double step = 0.02, double maxstep = 0.2)
     {
      int sar_handle=iSAR(symbol, timeframe, step, maxstep);
      if(sar_handle==INVALID_HANDLE)
        {
         Logger::Error("TrailingService","Can not execute Caculate Parabolic SAR");
         return EMPTY_VALUE;
        }
      double buffer[];
      ArraySetAsSeries(buffer,true); // set buffer like is a timeline
      if(CopyBuffer(sar_handle,0,0,1,buffer)<0)
         return 0;
      // ma is indexed 0 number
      return buffer[0];
     }
 
};