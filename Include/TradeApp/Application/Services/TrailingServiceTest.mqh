//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
#include  <TradeApp\Infrastructure\Storages\OpenTradeCommandStorage.mqh>
class TrailingServiceTest
  {
private:
   TradeCommandService* m_tradeCmdService;
public:
                     TrailingServiceTest(TradeCommandService &tradeCmdService)
     {
      m_tradeCmdService=&tradeCmdService;
     }
   bool              ExecuteTrailingModel(TradeCommandModel &model)
     {

      switch(model.Trailing.Trail)
        {
         case TrailMode::BREAKEVENT:
            return HandleTrailingBreackEvent(model);
         case TrailMode::FIXED:
            return HandleTrailingFixed(model);
         case TrailMode::STEP:
            return HandleTrailingStep(model);
         case TrailMode::ATR:
            return HandleTrailingAtr(model);
         case TrailMode::SWING:
            return HandleTrailingSwing(model);
         case TrailMode::MA:
            return HandleTrailingMa(model);
         case TrailMode::TP_LEVEL:
            return HandleTrailingTpLevel(model);
         case TrailMode::PARABOLICSAR:
            return HandleTrailingSar(model);
         default:
            return false;
        }
     }

   bool                 HandleTrailingBreackEvent(TradeCommandModel &model)
     {
      Logger::Info("TrailingService","Come to HandleTrailingBreackEvent");
      if(model.Side== ORDER_TYPE_BUY)
        {
         double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
         if(currentPrice==0)
           {
            Logger::Info("TrailingService","Can not get current price. Error code: "+IntegerToString(GetLastError()));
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

           }
         return true;

        }
   case ORDER_TYPE_SELL:
        {
         double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
         if(currentPrice==0)
           {
            Logger::Info("TrailingService","Can not get current price. Error code: "+IntegerToString(GetLastError()));
            return false;
           }

         if(model.Trailing.BreakEvent.TrickPoint>=currentPrice)
           {
            model.StopLoss= model.Trailing.BreakEvent.LockProfitPoint;
            if(!m_tradeCmdService.UpdateOpenTradeCommand(model))
              {
               Logger::Error("TrailingService","Can not update open trade command");
               return false;
              }
           }
         return true;
        }
     }

   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   bool              HandleTrailingFixed(TradeCommandModel &model)
     {
      switch(model.Side)
        {
         case ORDER_TYPE_BUY:
           {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double distancePrice = model.Trailing.Fixed.DistancePoint*ticketSize;
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            if(distancePrice+model.Entry<=currentPrice)
              {
               model.StopLoss= model.Entry + distancePrice;
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
         case ORDER_TYPE_SELL:
           {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double distancePrice = model.Trailing.Fixed.DistancePoint*ticketSize;
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
            if(distancePrice+model.Entry>=currentPrice)
              {
               model.StopLoss= model.Entry + distancePrice;
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
        }
      return false;
     }
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   bool              HandleTrailingStep(TradeCommandModel &model)
     {
      switch(model.Side)
        {
         case ORDER_TYPE_BUY:
           {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double startPrice = model.Trailing.Step.StartPoint*ticketSize;
            double stepPrice = model.Trailing.Step.StepPoint*ticketSize;
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            if(model.Entry + model.Trailing.Step.Count*startPrice<=currentPrice)
              {
               model.StopLoss= model.Entry +  model.Trailing.Step.Count*stepPrice;
               model.Trailing.Step.Count++;
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
         case ORDER_TYPE_SELL:
           {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double startPrice = model.Trailing.Step.StartPoint*ticketSize;
            double stepPrice = model.Trailing.Step.StepPoint*ticketSize;
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
            if(model.Entry + model.Trailing.Step.Count*startPrice>=currentPrice)
              {
               model.StopLoss= model.Entry +  model.Trailing.Step.Count*stepPrice;
               model.Trailing.Step.Count++;
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
        }
      return false;
     }
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   bool              HandleTrailingAtr(TradeCommandModel &model)
     {
      if(TimeCurrent()-model.Trailing.Atr.LastTimeUpdate<PeriodSeconds(model.Trailing.Atr.TimeFrame))
         return false;
      switch(model.Side)
        {
         case ORDER_TYPE_BUY:
           {
            double atrValue=iATR(model.SymbolName,model.Trailing.Atr.TimeFrame,model.Trailing.Atr.AtrPeriod);
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            if(atrValue+model.Entry>=currentPrice)
              {
               model.StopLoss= model.Entry + atrValue;
               model.Trailing.Atr.LastTimeUpdate=TimeCurrent();
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
         case ORDER_TYPE_SELL:
           {
            double atrValue=iATR(model.SymbolName,model.Trailing.Atr.TimeFrame,model.Trailing.Atr.AtrPeriod);
            double currentPrice = SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
            if(atrValue+model.Entry<=currentPrice)
              {
               model.StopLoss= model.Entry + atrValue;
               model.Trailing.Atr.LastTimeUpdate=TimeCurrent();
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
        }
      return false;
     }
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   bool              HandleTrailingSwing(TradeCommandModel &model)
     {
      if(TimeCurrent()-model.Trailing.Swing.LastTimeUpdate<PeriodSeconds(model.Trailing.Swing.TimeFrame))
         return false;
      switch(model.Side)
        {
         case ORDER_TYPE_BUY:
           {
            double lowSwing=FindSwingLow(model.SymbolName,model.Trailing.Swing.LeftBars,model.Trailing.Swing.RightBars,model.Trailing.Swing.MaxLookBackBars,model.Trailing.Swing.TimeFrame);
            if(lowSwing==EMPTY_VALUE)
               return false;
            if(model.StopLoss<lowSwing)
              {
               model.StopLoss=lowSwing;
               model.Trailing.Swing.LastTimeUpdate=TimeCurrent();
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
         case ORDER_TYPE_SELL:
           {
            double highSwing=FindSwingHigh(model.SymbolName,model.Trailing.Swing.LeftBars,model.Trailing.Swing.RightBars,model.Trailing.Swing.MaxLookBackBars,model.Trailing.Swing.TimeFrame);
            if(highSwing==EMPTY_VALUE)
               return false;
            if(model.StopLoss>highSwing)
              {
               model.StopLoss=highSwing;
               model.Trailing.Swing.LastTimeUpdate=TimeCurrent();
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
        }
      return false;
     }
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   bool              HandleTrailingMa(TradeCommandModel &model)
     {
      if(TimeCurrent()-model.Trailing.Ma.LastTimeUpdate<PeriodSeconds(model.Trailing.Ma.TimeFrame))
         return false;
      switch(model.Side)
        {
         case ORDER_TYPE_BUY:
           {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double maPrice= CalculateMAPrice(model.SymbolName,model.Trailing.Ma.TimeFrame,model.Trailing.Ma.Period,model.Trailing.Ma.Method, PRICE_CLOSE,1);
            if(maPrice==0)
              {
               Logger::Error("Trailing Service","Can not execute Trail Move Average due to Can not calculateMAPoint");
               return false;
              }
            double newSL=maPrice-model.Trailing.Ma.OffsetPoint*ticketSize;
            if(model.StopLoss<newSL)
              {
               model.StopLoss=newSL;
               model.Trailing.Ma.LastTimeUpdate=TimeCurrent();
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
         case ORDER_TYPE_SELL:
           {
            double ticketSize    = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double maPrice= CalculateMAPrice(model.SymbolName,model.Trailing.Ma.TimeFrame,model.Trailing.Ma.Period,model.Trailing.Ma.Method, PRICE_CLOSE,1);
            if(maPrice==0)
              {
               Logger::Error("Trailing Service","Can not execute Trail Move Average due to Can not calculateMAPoint");
               return false;
              }
            double newSL=maPrice+model.Trailing.Ma.OffsetPoint*ticketSize;
            if(model.StopLoss>newSL)
              {
               model.StopLoss=newSL;
               model.Trailing.Ma.LastTimeUpdate=TimeCurrent();
               return m_tradeCmdService.UpdateOpenTradeCommand(model);
              }
            return false;
           }
        }
      return false;
     }
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   bool              HandleTrailingTpLevel(TradeCommandModel &model)
     {
      switch(model.Side)
        {
         case ORDER_TYPE_BUY:
           {
            int size = ArraySize(model.Trailing.TakeProfits);
            double currentPrice =SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            for(int i=0; i<size; i++)
              {
               if(!model.Trailing.TakeProfits[i].IsClosed)
                 {
                  if(model.Trailing.TakeProfits[i].Price>currentPrice)
                     return false;
                  double partialCloseVolume = model.Trailing.TakeProfits[i].Percentage*model.Volume;
                  TradeCommandModel closeCmd;
                  closeCmd=model;
                  closeCmd.Volume = partialCloseVolume;
                  if(!m_tradeCmdService.PartialCloseTradeCommand(closeCmd))
                     return false;
                  long positionTicket =HistoryDealGetInteger(model.DealTicket,DEAL_POSITION_ID);
                  if(!PositionSelectByTicket(positionTicket))
                     return false;
                  model.Volume=PositionGetDouble(POSITION_VOLUME);
                  model.Trailing.TakeProfits[i].IsClosed=true;
                  return true;
                 }
              }
            return false;
           }
         case ORDER_TYPE_SELL:
           {
            int size = ArraySize(model.Trailing.TakeProfits);
            double currentPrice =SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            for(int i=0; i<size; i++)
              {
               if(!model.Trailing.TakeProfits[i].IsClosed)
                 {
                  if(model.Trailing.TakeProfits[i].Price>currentPrice)
                     return false;
                  double partialCloseVolume = model.Trailing.TakeProfits[i].Percentage*model.Volume;
                  TradeCommandModel closeCmd;
                  closeCmd=model;
                  closeCmd.Volume = partialCloseVolume;
                  if(!m_tradeCmdService.PartialCloseTradeCommand(closeCmd))
                     return false;
                  long positionTicket =HistoryDealGetInteger(model.DealTicket,DEAL_POSITION_ID);
                  if(!PositionSelectByTicket(positionTicket))
                     return false;
                  model.Volume=PositionGetDouble(POSITION_VOLUME);
                  model.Trailing.TakeProfits[i].IsClosed=true;
                  return m_tradeCmdService.UpdateOpenTradeCommand(model);
                 }
              }
            return false;
           }
        }
      return false;
     }
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   bool              HandleTrailingSar(TradeCommandModel &model)
     {
      if(TimeCurrent()-model.Trailing.ParabolicSar.LastTimeUpdate<PeriodSeconds(model.Trailing.ParabolicSar.TimeFrame))
         return false;
      double sarPrice= CalculateSARPrice(model.SymbolName,model.Trailing.ParabolicSar.TimeFrame,model.Trailing.ParabolicSar.Step,model.Trailing.ParabolicSar.Maximum);
      if(sarPrice==0)
        {
         Logger::Error("Trailing Service","Can not execute Trail Parabolic SAR due to Can not calculateSAR Prie");
         return false;
        }
      switch(model.Side)
        {
         case ORDER_TYPE_BUY:
           {
            double ticketSize = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double newSL=sarPrice-model.Trailing.ParabolicSar.OffsetPoint*ticketSize;
            if(model.StopLoss>newSL)
               return false;
            model.StopLoss = newSL;
            return m_tradeCmdService.UpdateOpenTradeCommand(model);
           }
         case ORDER_TYPE_SELL:
           {
            double ticketSize = SymbolInfoDouble(model.SymbolName,SYMBOL_TRADE_TICK_SIZE);
            double newSL=sarPrice+model.Trailing.ParabolicSar.OffsetPoint*ticketSize;
            if(model.StopLoss<newSL)
               return false;
            model.StopLoss = newSL;
            return m_tradeCmdService.UpdateOpenTradeCommand(model);
           }
        }
      return false;
     }
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   double            FindSwingLow(string symbol, int leftbars,int rightbars, int maxlookbackbars,ENUM_TIMEFRAMES timeframe)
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
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
   double            FindSwingHigh(string symbol, int leftbars,int rightbars, int maxlookbackbars,ENUM_TIMEFRAMES timeframe)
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

   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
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
   //+------------------------------------------------------------------+
   //|                                                                  |
   //+------------------------------------------------------------------+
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

//+------------------------------------------------------------------+
