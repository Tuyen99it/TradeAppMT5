#include  <TradeApp\Domain\Models\TradeCommandmodel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class MaTrailing:public ITrailingStopLoss{
   private:
      TradeCommandService* m_tradeCmdService;
   public:
      MaTrailing(TradeCommandService &tradeCmdService){
         m_tradeCmdService=&tradeCmdService;
      }
      TrailMode GetType(){
         return TrailMode::MA;
      }
      bool Execute(TradeCommandModel &model){
         Logger::Info("MaTrailing","Come to Execute");
         if(model.Trailing.Trail!=TrailMode::MA){
            Logger::Error("MaTrailing","Trailing mode is not suitable. Trail: "+EnumToString(model.Trailing.Trail));
            return false;
         }
         if(TimeCurrent()-model.Trailing.Ma.LastTimeUpdate<PeriodSeconds(model.Trailing.Ma.TimeFrame)){
            Logger::Info("MaTrailing","Time is small than interval ");
            return true;
         }
         if(model.Side!=ORDER_TYPE_BUY&&model.Side!=ORDER_TYPE_SELL){
            Logger::Info("MaTrailing","Model Side is not suitable. Trade Side: "+EnumToString(model.Side));
            return false;
         }
         else if(model.Side==ORDER_TYPE_BUY){
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double maPrice= CalculateMAPrice(model.SymbolName,model.Trailing.Ma.TimeFrame,model.Trailing.Ma.Period,model.Trailing.Ma.Method, PRICE_CLOSE,1);
            if(maPrice==0)
            {
               Logger::Error("MaTrailing","Can not calculate ma price");
               return false;
            }
            double newSL=maPrice-model.Trailing.Ma.OffsetPoint*ticketSize;
            if(model.StopLoss<newSL)
            { 
               model.StopLoss=newSL;
               model.Trailing.Ma.LastTimeUpdate=TimeCurrent();
              if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("MaTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("MaTrailing","Update open trade command successfully");
            }
            return true;
            
         }
         else {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double maPrice= CalculateMAPrice(model.SymbolName,model.Trailing.Ma.TimeFrame,model.Trailing.Ma.Period,model.Trailing.Ma.Method, PRICE_CLOSE,1);
            if(maPrice==0)
            {
               Logger::Error("MaTrailing","Can not calculate ma price");
               return false;
            }
            double newSL=maPrice+model.Trailing.Ma.OffsetPoint*ticketSize;
            if(model.StopLoss>newSL)
            { 
              model.StopLoss=newSL;
              model.Trailing.Ma.LastTimeUpdate=TimeCurrent();
              if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("MaTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("MaTrailing","Update open trade command successfully");
            }
            return true;
         }
        
      }
   private:
     double            CalculateMAPrice(string symbol, ENUM_TIMEFRAMES timeframe,int period, ENUM_MA_METHOD method, ENUM_APPLIED_PRICE price, int shift=0)
     {
      int ma_handle=iMA(symbol,timeframe,period,shift,method,price);
      if(ma_handle==INVALID_HANDLE)
        {
         Logger::Error("TrailingService","Can not execute Caculate MA");
         return EMPTY_VALUE;
        }
      double buffer[];
      ArraySetAsSeries(buffer,true); // set buffer like is a timeline
      if(CopyBuffer(ma_handle,0,0,shift,buffer)<0)
         return 0;
      // ma is indexed 0 number
      return buffer[0];

     }
 
};