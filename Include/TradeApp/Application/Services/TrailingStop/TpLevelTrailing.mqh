#include  <TradeApp\Domain\models\TradeCommandModel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Application\Services\TradeCommandService.mqh>
#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class TpLevelTrailing:public ITrailingStopLoss{
   private:
      TradeCommandService* m_tradeCmdService;
   public:
      TpLevelTrailing(TradeCommandService &tradeCmdService){
         m_tradeCmdService=&tradeCmdService;
      }
      TrailMode GetType(){
         return TrailMode::TP_LEVEL;
      }
      bool Execute(TradeCommandModel &model){
         Logger::Info("TpLevelTrailing","Come to Execute");
         if(model.Trailing.Trail!=TrailMode::TP_LEVEL){
            Logger::Error("TpLevelTrailing","Trailing mode is not suitable. Trail: "+EnumToString(model.Trailing.Trail));
            return false;
         }
         int size = ArraySize(model.Trailing.TakeProfits);
         if(size<=0){
            Logger::Error("TpLevelTrailing","There is no tptrailing object");
            return false;
         }
         if(model.Side!=ORDER_TYPE_BUY&&model.Side!=ORDER_TYPE_SELL){
            Logger::Info("TpLevelTrailing","model Side is not suitable. Trade Side: "+EnumToString(model.Side));
            return false;
         }
         else if(model.Side==ORDER_TYPE_BUY){
            
            double currentPrice =SymbolInfoDouble(model.SymbolName,SYMBOL_ASK);
            for(int i=0; i<size; i++)
            {
               
               if(model.Trailing.TakeProfits[i].IsClosed) continue;
                
               if(currentPrice<model.Trailing.TakeProfits[i].Price){
                  Logger::Info("TpLevelTrailing","Current price is small than TP price. TP index: "+IntegerToString(i));
                  return false;
               }
                  
               double partialCloseVolume = model.Trailing.TakeProfits[i].Percentage*model.Volume;
               TradeCommandModel closeCmd;
               closeCmd=model;
               closeCmd.Volume = partialCloseVolume;
               if(!m_tradeCmdService.PartialCloseTradeCommand(closeCmd)){
                  Logger::Error("TpLevelTrailing","Can not execuate PartialCloseTradeCommand of CommandId: "+closeCmd.Id+". ErrorCode: "+IntegerToString(GetLastError()));
                  return false;
               }
               if(!m_tradeCmdService.GetPositionTicket(model)){
                  Logger::Error("TpLevelTrailing","Can not get PostionId of CommandId: "+closeCmd.Id+". ErrorCode: "+IntegerToString(GetLastError()));
                  return false;
               }
               if(!PositionSelectByTicket(model.PositionTicket)){
                  Logger::Error("TpLevelTrailing","Can not select PostionId of CommandId: "+closeCmd.Id+". ErrorCode: "+IntegerToString(GetLastError()));
                  return false;
               }
                  
               model.Volume=PositionGetDouble(POSITION_VOLUME);
               model.Trailing.TakeProfits[i].IsClosed=true;
               return true;
             
            }
            Logger::Info("TpLevelTrailing","All Tp object are execuated");
            return false;
            
         }
         else{
            double currentPrice =SymbolInfoDouble(model.SymbolName,SYMBOL_BID);
            for(int i=0; i<size; i++)
            {
               
               if(model.Trailing.TakeProfits[i].IsClosed) continue;
                
               if(currentPrice>model.Trailing.TakeProfits[i].Price){
                  Logger::Info("TpLevelTrailing","Current price is small than TP price. TP index: "+IntegerToString(i));
                  return false;
               }
                  
               double partialCloseVolume = model.Trailing.TakeProfits[i].Percentage*model.Volume;
               TradeCommandModel closeCmd;
               closeCmd=model;
               closeCmd.Volume = partialCloseVolume;
               if(!m_tradeCmdService.PartialCloseTradeCommand(closeCmd)){
                  Logger::Error("TpLevelTrailing","Can not execuate PartialCloseTradeCommand of CommandId: "+closeCmd.Id+". ErrorCode: "+IntegerToString(GetLastError()));
                  return false;
               }
               if(!m_tradeCmdService.GetPositionTicket(model)){
                  Logger::Error("TpLevelTrailing","Can not get PostionId of CommandId: "+closeCmd.Id+". ErrorCode: "+IntegerToString(GetLastError()));
                  return false;
               }
               if(!PositionSelectByTicket(model.PositionTicket)){
                  Logger::Error("TpLevelTrailing","Can not select PostionId of CommandId: "+closeCmd.Id+". ErrorCode: "+IntegerToString(GetLastError()));
                  return false;
               }
                  
               model.Volume=PositionGetDouble(POSITION_VOLUME);
               model.Trailing.TakeProfits[i].IsClosed=true;
               return true;
             
            }
            Logger::Info("TpLevelTrailing","All Tp object are execuated");
            return false;
         
            
         }        
      }
      
};