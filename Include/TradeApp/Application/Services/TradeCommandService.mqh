#include <TradeApp\Domain\Models\TradeCommandModel.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include <Trade\Trade.mqh>
class TradeCommandService{
   private:
      CTrade*                     m_trade;
      
   public:
      TradeCommandService(CTrade &trade){
         m_trade              = &trade;
      } 
      bool CreateTradeCommand(TradeCommandModel &model){
         if(model.Id==NULL){
            Logger::Error("TradeCommandService","Can not execute Trade Command because ID is null");
            return false; 
         }
         if(model.SymbolName==NULL||model.SymbolName==""){
            Logger::Error("TradeCommandService","Can not execute Trade Command because SymbolName is null");
            return false; 
         }
         if(model.Type!=CREATE){
            Logger::Error("TradeCommandService","Can not execute Trade Command because Type is not create");
            return false; 
         }
        switch(model.Side){
            case ORDER_TYPE_BUY:{
               if(!CreateBuyCommand(model)){
                  model.CurrentStatus = ERROR;
                  return false;
               }
                // update model status
               model.CurrentStatus = TradeCommandStatus::OPEN;
               model.DealTicket    = m_trade.ResultDeal();
               model.OrderTicket   = m_trade.ResultOrder(); 
               return true;
            }
            case ORDER_TYPE_SELL:{
               if(!CreateSellCommand(model)){
                  model.CurrentStatus=ERROR;
                  return false;
               } 
               model.CurrentStatus = TradeCommandStatus::OPEN;
               model.DealTicket    = m_trade.ResultDeal();
               model.OrderTicket   = m_trade.ResultOrder();
             
               return true;
            
            }
            case ORDER_TYPE_BUY_STOP:{
               if(!CreateBuyStopCommand(model)) {
                  model.CurrentStatus = ERROR;
                  return false;
               }
               model.CurrentStatus  = ORDER;
               model.OrderTicket    = m_trade.ResultOrder();
               return true;
            }
            case ORDER_TYPE_SELL_STOP:{
               if(!CreateSellStopCommand(model)) {
                  model.CurrentStatus = ERROR;
                  return false;
               }
               model.CurrentStatus  = ORDER;
               model.OrderTicket    = m_trade.ResultOrder();
               model.PositionTicket=(ulong)HistoryOrderGetInteger(model.OrderTicket,ORDER_POSITION_ID);
               return true;
               
            }
            case ORDER_TYPE_BUY_LIMIT:{
               if(!CreateBuyLimitCommand(model)) {
                  model.CurrentStatus = ERROR;
                  return false;
               }
               model.CurrentStatus  = ORDER;
               model.OrderTicket    = m_trade.ResultOrder();
               model.PositionTicket=(ulong)HistoryOrderGetInteger(model.OrderTicket,ORDER_POSITION_ID);
               return true;
            }
            case ORDER_TYPE_SELL_LIMIT:{
               if(!CreateSellLimitCommand(model)) {
                  model.CurrentStatus = ERROR;
                  return false;
               }
               model.CurrentStatus  = ORDER;
               model.OrderTicket    = m_trade.ResultOrder();
               model.PositionTicket=(ulong)HistoryOrderGetInteger(model.OrderTicket,ORDER_POSITION_ID);
               return true;
            }
            case ORDER_TYPE_BUY_STOP_LIMIT:{
               if(!CreateBuyStopLimitCommand(model)) {
                  model.CurrentStatus = ERROR;
                  return false;
               }
               model.CurrentStatus  = ORDER;
               model.OrderTicket    = m_trade.ResultOrder();
               model.PositionTicket=(ulong)HistoryOrderGetInteger(model.OrderTicket,ORDER_POSITION_ID);
               return true;
            }
            case ORDER_TYPE_SELL_STOP_LIMIT:{
                if(!CreateSellStopLimitCommand(model)) {
                  model.CurrentStatus = ERROR;
                  return false;
               }
               model.CurrentStatus  = ORDER;
               model.OrderTicket    = m_trade.ResultOrder();
               model.PositionTicket=(ulong)HistoryOrderGetInteger(model.OrderTicket,ORDER_POSITION_ID);
               return true;
            }
            default:{
               Logger::Error("TradeCommandService","Can not execute Trade Command service due to model.Side is not suitable");
               return false; 
            }
               
         }
         return true;
      }   
      bool UpdateOpenTradeCommand(TradeCommandModel &model){
        // validate
         if(model.Id==NULL){
            Logger::Error("TradeCommandService","Can not execute Trade Command because ID is null");
            return false; 
         }
         if(model.CurrentStatus!=OPEN) return false;
         if(!HistoryDealSelect(model.DealTicket)){
            Logger::Error("TradeCommandService"," Can not execute close position due to can not select open position by model.DealTicket" );
            model.CurrentStatus=ERROR;
         }
         long positionTicket=HistoryDealGetInteger(model.DealTicket,DEAL_POSITION_ID);
         
         if(!m_trade.PositionModify(positionTicket,model.StopLoss,model.TakeProfit)){
            Logger::Error("TradeCommandService"," Can not update open position" );
            model.CurrentStatus=ERROR;
            return false;
         }
         return true;
      }
      bool CloseTradeCommand(TradeCommandModel &model){
         // validate
         if(model.Id==NULL){
            Logger::Error("TradeCommandService","Can not execute Trade Command because ID is null");
            return false; 
         }
         if(model.Type!=CLOSE_POSITION){
            Logger::Error("TradeCommandService","Can not execute Trade Command because Type is not create");
            return false; 
         }
         if(model.Side==NULL){
            Logger::Error("TradeCommandService"," Can not execute Trade Command due to model.Side is null" );
            return false;
         }
         if(model.CurrentStatus==OPEN){
               if(!HistoryDealSelect(model.DealTicket)){
                  Logger::Error("TradeCommandService"," Can not execute close position due to can not select open position by model.DealTicket" );
                  model.CurrentStatus=ERROR;
               }
               long positionTicket=HistoryDealGetInteger(model.DealTicket,DEAL_POSITION_ID);
               if(!m_trade.PositionClose(positionTicket)){
                  Logger::Error("TradeCommandService"," Can not execute close position due to can not select open position by model.DealTicket" );
                  model.CurrentStatus=ERROR;
               }
               model.CurrentStatus=CLOSED;
         }
         return false;   
      }
      bool PartialCloseTradeCommand(TradeCommandModel &model){
         // validate
         if(model.Id==NULL){
            Logger::Error("TradeCommandService","Can not execute Trade Command because ID is null");
            return false; 
         }
         if(model.Type!=PARTIAL_CLOSE_POSITION){
            Logger::Error("TradeCommandService","Can not execute Trade Command because Type is not create");
            return false; 
         }
         if(model.Side==NULL){
            Logger::Error("TradeCommandService"," Can not execute Trade Command due to model.Side is null" );
            return false;
         }
         if(model.CurrentStatus==OPEN){
               if(!HistoryDealSelect(model.DealTicket)){
                  Logger::Error("TradeCommandService"," Can not execute close position due to can not select open position by model.DealTicket" );
                  model.CurrentStatus=ERROR;
               }
               long positionTicket=HistoryDealGetInteger(model.DealTicket,DEAL_POSITION_ID);
               if(m_trade.PositionClose(positionTicket)){
                  Logger::Error("TradeCommandService"," Can not execute close position due to can not select open position by model.DealTicket" );
                  model.CurrentStatus=ERROR;
               }
               model.CurrentStatus=PARTIAL_CLOSED;
         }
         return false;   
      }
      bool CancelTradeCommand(TradeCommandModel &model){
         // validate
         if(model.Id==NULL){
            Logger::Error("TradeCommandService","Can not execute Trade Command because ID is null");
            return false; 
         }
         if(model.Type!=CANCEL){
            Logger::Error("TradeCommandService","Can not execute Trade Command because Type is not create");
            return false; 
         }
         if(model.Side==NULL){
            Logger::Error("TradeCommandService"," Can not execute Trade Command due to model.Side is null" );
            return false;
         }
         if(model.CurrentStatus==ORDER){
               if(!OrderSelect(model.OrderTicket)){
                  Logger::Error("TradeCommandService"," Can not execute close position due to can not select order by model.DealTicket" );
                  model.CurrentStatus=ERROR;
               }
               
               if(m_trade.OrderDelete(model.OrderTicket)){
                  Logger::Error("TradeCommandService"," Can not execute cancel  due to server have problem" );
                  model.CurrentStatus=ERROR;
               }
               model.CurrentStatus=CANCELED;
         }
         return false;   
      }
      bool GetPositionTicket(TradeCommandModel &model){
         if(model.PositionTicket!=0) return true;
         // update Positionticket
         if(model.DealTicket==0&&model.OrderTicket==0){
            Logger::Error("TpLevelTrailing","Can not get PositionId because DealId and OrderId are empty");
            return false;
         }
         else if(model.OrderTicket!=0){
            if(!HistoryOrderSelect(model.OrderTicket)){
               Logger::Error("TpLeverTrailing","Can not select HistoryOrder by OrderId: "+IntegerToString(model.OrderTicket)+". ErrorCode: "+IntegerToString(GetLastError()));
               return false;
            }
            model.PositionTicket= HistoryOrderGetInteger(model.OrderTicket,ORDER_POSITION_ID);
            if(model.PositionTicket==0){
               Logger::Error("TpLeverTrailing","Can not get PositionId by OrderId: "+IntegerToString(model.OrderTicket)+". ErrorCode: "+IntegerToString(GetLastError()));
               return false;
            }
            
         }
         else{
            if(!HistoryDealSelect(model.DealTicket)){
               Logger::Error("TpLeverTrailing","Can not select HistoryOrder by Deal: "+IntegerToString(model.DealTicket)+". ErrorCode: "+IntegerToString(GetLastError()));
               return false;
            }
            model.PositionTicket= HistoryDealGetInteger(model.OrderTicket,DEAL_POSITION_ID);
            if(model.PositionTicket==0){
               Logger::Error("TpLeverTrailing","Can not get PositionId by DealId: "+IntegerToString(model.OrderTicket)+". ErrorCode: "+IntegerToString(GetLastError()));
               return false;
            }
         }
         return true;
         
      }
   private:

      bool CreateBuyCommand(TradeCommandModel &model){ 
         if(model.Side!=ORDER_TYPE_BUY){
            Logger::Error("TradeCommandService","Can not execute create Buy command  because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;
         
         // caculate trade model.Volume
         
         // get entry price with model.Side
         model.Entry=SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         if(!OrderCalcProfit(model.Side,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not execute create MarketPosition because can not calcuatle execule model.Volume. Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
      
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));

         
         // Normalize Stoploss and
         // calcualte take profit
         return m_trade.PositionOpen(model.SymbolName,model.Side,model.Volume,model.Entry,model.StopLoss,model.TakeProfit,model.Id);
         //return m_trade.PositionOpen(model.SymbolName,model.Side,model.Volume,model.Entry,model.StopLoss,model.TakeProfit,model.Id);
      }   
      bool CreateSellCommand(TradeCommandModel &model){
         
         if(model.Side!=ORDER_TYPE_SELL){
            Logger::Error("TradeCommandService","Can not execute create Sell command  because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;

         model.Entry=SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         //Logger::Info("TradeCommandService",EnumToString(model.Side));
         //Logger::Info("TradeCommandService",model.SymbolName);
         //Logger::Info("TradeCommandService",DoubleToString(model.Entry,4));
         //Logger::Info("TradeCommandService",DoubleToString(model.StopLoss,4));
         //Logger::Info("TradeCommandService",DoubleToString(lossPerLot,4));
         if(!OrderCalcProfit(model.Side,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not calcualate Loss Money per lot. Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
      
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));

         return m_trade.PositionOpen(model.SymbolName,model.Side,model.Volume,model.Entry,model.StopLoss,model.TakeProfit,model.Id);
      }     
      bool CreateBuyStopCommand(TradeCommandModel &model)
      {
        
         if(model.Side!=ORDER_TYPE_BUY_STOP){
            Logger::Error("TradeCommandService","Can not execute create Buy Stop because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;
 
         
         // get entry price with model.Side
         model.Entry=model.StopPrice;
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         if(!OrderCalcProfit(ORDER_TYPE_BUY,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not execute create Buy STop because can not calculate LotPerLot . Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
         
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));

         // Execute Trade command
         return m_trade.OrderOpen(model.SymbolName,model.Side,model.Volume,model.LimitPrice,model.Entry,model.StopLoss,model.TakeProfit,ORDER_TIME_GTC,0,model.Id);
          
      }     
      bool CreateSellStopCommand(TradeCommandModel &model)
      {
         
         if(model.Side!=ORDER_TYPE_SELL_STOP){
            Logger::Error("TradeCommandService","Can not execute create Sell Stop because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;
         model.Entry=model.StopPrice;
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         if(!OrderCalcProfit(ORDER_TYPE_SELL,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not execute create Sell STop because can not calcuatle LossPerLot. Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
         
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));

         
         // Execute Trade command
         return m_trade.OrderOpen(model.SymbolName,model.Side,model.Volume,model.LimitPrice,model.Entry,model.StopLoss,model.TakeProfit,ORDER_TIME_GTC,0,model.Id);
       
      }
      bool CreateBuyLimitCommand(TradeCommandModel &model)
      {
         
         if(model.Side!=ORDER_TYPE_BUY_LIMIT){
            Logger::Error("TradeCommandService","Can not execute create Buy Limit because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;

         
         // get entry price with model.Side
         model.Entry=model.LimitPrice;
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         
         //Logger::Info("TradeCommandService",EnumToString(model.Side));
        // Logger::Info("TradeCommandService",model.SymbolName);
         //Logger::Info("TradeCommandService",DoubleToString(model.Entry,4));
         //Logger::Info("TradeCommandService",DoubleToString(model.LimitPrice,4));
         //Logger::Info("TradeCommandService",DoubleToString(model.StopLoss,4));
         //Logger::Info("TradeCommandService",DoubleToString(lossPerLot,4));
         
         if(!OrderCalcProfit(ORDER_TYPE_BUY,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not execute create Buy Limit because do not calculate LossPerLoss. Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
         
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));
         
         return m_trade.OrderOpen(model.SymbolName,model.Side,model.Volume,model.LimitPrice,model.Entry,model.StopLoss,model.TakeProfit,ORDER_TIME_GTC,0,model.Id);

      }  
      bool CreateSellLimitCommand(TradeCommandModel &model)
      {
         
         if(model.Side!=ORDER_TYPE_SELL_LIMIT){
            Logger::Error("TradeCommandService","Can not execute create Sell Limit because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;
         
         // get entry price with model.Side
         model.Entry=model.LimitPrice;
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         if(!OrderCalcProfit(ORDER_TYPE_SELL,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not execute create Sell Limit because can not calcuatle LossPerLot. Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
         
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));
         
         return m_trade.OrderOpen(model.SymbolName,model.Side,model.Volume,model.LimitPrice,model.Entry,model.StopLoss,model.TakeProfit,ORDER_TIME_GTC,0,model.Id);
       
         
      }  
      bool CreateBuyStopLimitCommand(TradeCommandModel &model)
      {
         
         if(model.Side!=ORDER_TYPE_BUY_STOP_LIMIT){
            Logger::Error("TradeCommandService","Can not execute create BUY STOP Limit because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;
         
       
         // get entry price with model.Side
         model.Entry=model.LimitPrice;
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         if(!OrderCalcProfit(ORDER_TYPE_BUY,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not calcualte LossPerLot. Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
         
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));
         
         return m_trade.OrderOpen(model.SymbolName,model.Side,model.Volume,model.StopPrice,model.Entry,model.StopLoss,model.TakeProfit,ORDER_TIME_GTC,0,model.Id);
      }  
      bool CreateSellStopLimitCommand(TradeCommandModel &model)
      {
         
         if(model.Side!=ORDER_TYPE_SELL_STOP_LIMIT){
            Logger::Error("TradeCommandService","Can not execute create SELL STOP Limit because Side is not suitable");
            return false; 
         }
         // caculator model.Volume from risk and account
         double balance=AccountInfoDouble(ACCOUNT_BALANCE);
         if(balance<=0)
         {
           Print("Your balance is not enough");
           return false;
         }
         // calculate risk money
         double riskMoney=model.Risk*balance/100.0;
 
         
         // get entry price with model.Side
         model.Entry=model.LimitPrice;
         // caculate the profit with 1 lot of symbol in the current exchange 
         double lossPerLot;
         if(!OrderCalcProfit(ORDER_TYPE_SELL,model.SymbolName,1,model.Entry,model.StopLoss,lossPerLot)){
            int errCode = GetLastError();
            Logger::Error("TradeCommandService","Can not execute create Sell Limit because can not calcuatle execule model.Volume. Error code:"+StringFormat("%d",errCode));
            return false; 
         }
         lossPerLot=MathAbs(lossPerLot);
         if(lossPerLot<=0) return false;
         model.Volume=riskMoney/lossPerLot;
         // Normalize to broker requirement
         double step =SymbolInfoDouble(model.SymbolName, SYMBOL_VOLUME_STEP);
         double min= SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MIN);
         double max=SymbolInfoDouble(model.SymbolName,SYMBOL_VOLUME_MAX);
         
         model.Volume=MathFloor(model.Volume/step)*step;
         model.Volume=MathMax(min,MathMin(model.Volume,max));
         
         return m_trade.OrderOpen(model.SymbolName,model.Side,model.Volume,model.LimitPrice,model.Entry,model.StopLoss,model.TakeProfit,ORDER_TIME_GTC,0,model.Id);
      }

      
};