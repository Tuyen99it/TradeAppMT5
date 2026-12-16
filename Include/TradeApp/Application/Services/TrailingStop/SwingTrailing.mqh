#include  <TradeApp\Domain\models\TradeCommandmodel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class SwingTrailing:public ITrailingStopLoss{
   private:
      TradeCommandService* m_tradeCmdService;
   public:
      SwingTrailing(TradeCommandService &tradeCmdService){
         m_tradeCmdService=&tradeCmdService;
      }
      TrailMode GetType(){
         return TrailMode::SWING;
      }
      bool Execute(TradeCommandModel &model){
         Logger::Info("SwingTrailing","Come to Execute");
         if(model.Trailing.Trail!=TrailMode::SWING){
            Logger::Error("SwingTrailing","Trailing mode is not suitable. Trail: "+EnumToString(model.Trailing.Trail));
            return false;
         }
         if(TimeCurrent()-model.Trailing.Swing.LastTimeUpdate<PeriodSeconds(model.Trailing.Swing.TimeFrame)){
            Logger::Info("SwingTrailing","Time is small than interval ");
            return true;
         }
         if(model.Side!=ORDER_TYPE_BUY&&model.Side!=ORDER_TYPE_SELL){
            Logger::Info("SwingTrailing","model Side is not suitable. Trade Side: "+EnumToString(model.Side));
            return false;
         }
         else if(model.Side==ORDER_TYPE_BUY){
            double lowSwing=FindSwingLow(model.SymbolName,model.Trailing.Swing.LeftBars,model.Trailing.Swing.RightBars,model.Trailing.Swing.MaxLookBackBars,model.Trailing.Swing.TimeFrame);
            if(lowSwing==EMPTY_VALUE){
               Logger::Error("SwingTrailing","Can not calculate low swing");
               return false;
            } 
            if(model.StopLoss<lowSwing)
            {
               model.StopLoss=lowSwing;
               model.Trailing.Swing.LastTimeUpdate=TimeCurrent();
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("SwingTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("SwingTrailing","Update open trade command successfully");
            }
             return true;
            
         }
         else {
            double highSwing=FindSwingHigh(model.SymbolName,model.Trailing.Swing.LeftBars,model.Trailing.Swing.RightBars,model.Trailing.Swing.MaxLookBackBars,model.Trailing.Swing.TimeFrame);
            if(highSwing==EMPTY_VALUE){
               Logger::Error("SwingTrailing","Can not calculate low swing");
               return false;
            } 
            if(model.StopLoss>highSwing)
            {
               model.StopLoss=highSwing;
               model.Trailing.Swing.LastTimeUpdate=TimeCurrent();
               if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
               {
                  Logger::Error("SwingTrailing","Can not update open trade command");
                  return false;
               }
               Logger::Info("SwingTrailing","Update open trade command successfully");
            }
             return true;
         }
        
      }
   private:
     double FindSwingLow(string symbol, int leftbars,int rightbars, int maxlookbackbars,ENUM_TIMEFRAMES timeframe)
     {
        for(int i=1+rightbars;i<maxlookbackbars;i++)
        {
         double currentLow=iLow(symbol,timeframe,i);
         // check to left side
         bool isSwing=true;
         for(int l=1; l<=leftbars;l++)
          {
            if(currentLow>=iLow(symbol,timeframe,i+l))
            {
               isSwing=false;
               break;
            }
          }
         if(!isSwing)
         {
            continue;
         }
         for(int r=1; r<=rightbars;r++)
         {
            if(currentLow>=iLow(symbol,timeframe,i-r))
            {
               isSwing=false;
               break;
            }
         }
         if(isSwing)
            return currentLow;
        }
      return EMPTY_VALUE;
     }

   double FindSwingHigh(string symbol, int leftbars,int rightbars, int maxlookbackbars,ENUM_TIMEFRAMES timeframe)
     {
      for(int i=1+rightbars;i<maxlookbackbars;i++)
        {
         double currentHigh=iHigh(symbol,timeframe,i);
         // check to left side
         bool isSwing=true;
         for(int l=1; l<=leftbars;l++)
           {
            if(currentHigh<=iHigh(symbol,timeframe,i+l))
              {
               isSwing=false;
               break;
              }
           }
         if(!isSwing)
           {
            continue;
           }
         for(int r=1; r<=rightbars;r++)
           {
            if(currentHigh>=iHigh(symbol,timeframe,i-r))
              {
               isSwing=false;
               break;
              }
           }
         if(isSwing)
            return currentHigh;
        }
      return EMPTY_VALUE;
     }
      
};