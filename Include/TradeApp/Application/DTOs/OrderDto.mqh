#include <TradeApp\Application\DTOs\BaseDto.mqh>
#include <TradeApp\Domain\Models\OrderModel.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Infrastructure\Helper\DtoHelper.mqh>
#include <TradeApp\Infrastructure\Helper\JsonHelper.mqh>
#include <JAson.mqh>


class OrderDto : public BaseDto
{
   private:
      string GenerateCommond(string data){
         if(StringLen(data)>0) return ",";
         return "";
      }
   public:
      string               Id;
      string               SymbolName;
      long                 Ticket;
      datetime             TimeSetup;
      ENUM_ORDER_TYPE      Type;// BUY,SELL, BUY_LIMIT, SELL_LIMIT, BUY_STOP, SELL_STOP, BUY_STOP_LIMIT, SELL_STOP_LIMIT
      ENUM_ORDER_STATE     State; // STARTED, PLACED, CANCELED, PARTIAL, FILLED, REJECTED, EXPIRED, REQUEST_ADD, REQUEST_MODIFY, REQUEST_CANCEL
      ENUM_ORDER_REASON    Reason;
      datetime             TimeExpiration;
      double               PriceTrigger;
      datetime             TimeDone;
      long                 TimeSetupMsc;
      long                 TimeDoneMsc;
      long                 PositionId;  
      double               VolumeInitial;
      double               VolumeCurrent;
      double               PriceOpen;
      double               StopLoss;
      double               TakeProfit;
      double               PriceStopLimit;
      
       
      
       
   bool FromString(CJAVal &root)
   {
      // type
      JsonHelper::ReadString(root,"id",Id);
      JsonHelper::ReadString(root,"symbolname", SymbolName);
      JsonHelper::ReadLong(root,"ticket", Ticket);
      JsonHelper::ReadDateTime(root,"timesetup",TimeSetup);
      JsonHelper::ReadEnum(root,"type", Type);
      JsonHelper::ReadEnum(root,"state", State );
      JsonHelper::ReadEnum(root,"reason",Reason);
     
      JsonHelper::ReadDateTime(root,"timeexpiration", TimeExpiration);
      JsonHelper::ReadDouble(root,"pricetrigger",PriceTrigger);
      JsonHelper::ReadDateTime(root,"timedone", TimeDone);
      JsonHelper::ReadLong(root,"timesetupmsc", TimeSetupMsc);
      JsonHelper::ReadLong(root,"timedonemsc",TimeDoneMsc);
      JsonHelper::ReadLong(root,"positionid",PositionId);
      JsonHelper::ReadDouble(root,"priceopen", PriceOpen);
      JsonHelper::ReadDouble(root,"stoploss",StopLoss );
      JsonHelper::ReadDouble(root,"takeprofit",TakeProfit);
      JsonHelper::ReadDouble(root,"pricestoplimit",PriceStopLimit);
      Logger::Info("TradeTransaction Dto","Parse Trade Transaction  Dto successfull");
      return true;
   }
   
   void* ToModel()
   {
      OrderModel *model=new OrderModel();
      model.Id                            =Id;
      model.SymbolName                    =SymbolName;
      model.Ticket                        =Ticket;
      model.TimeSetup                     =TimeSetup;
      model.Type                          =Type;// BUY,SELL, BUY_LIMIT, SELL_LIMIT, BUY_STOP, SELL_STOP, BUY_STOP_LIMIT, SELL_STOP_LIMIT
      model.State                         =State; // STARTED, PLACED, CANCELED, PARTIAL, FILLED, REJECTED, EXPIRED, REQUEST_ADD, REQUEST_MODIFY, REQUEST_CANCEL
      model.Reason                        =Reason;
      model.TimeExpiration                =TimeExpiration;
      model.TimeDone                      =TimeDone;
      model.TimeSetupMsc                  =TimeSetupMsc;
      model.TimeDoneMsc                   =TimeDoneMsc;
      model.PositionId                    =PositionId;  
      model.VolumeInitial                 =VolumeInitial;
      model.VolumeCurrent                 =VolumeCurrent;
      model.PriceOpen                     =PriceOpen;
      model.StopLoss                      =StopLoss;
      model.TakeProfit                    =TakeProfit;
      model.PriceStopLimit                =PriceStopLimit;
        
      Logger::Info("Order Dto","Parse to Order model successfull");
      return model;
   }

   string ToJson()
   {
      string json="{";
      string data="";
      if(Id!=NULL||Id!=""){
         data+=JsonHelper::JsonFromString("id",Id);
      }
      if(SymbolName!=""){
         data+=GenerateCommond(data)+JsonHelper::JsonFromString("symbolname",SymbolName);
      }
      if(Ticket!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("ticket",Ticket);
      }
      if(TimeSetup!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDateTime("timesetup",TimeSetup);
      }
      if(Type!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("type",Type);
      }
      if(State!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("state",State);
      }
      if(Reason!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("reason",Reason);
      }
      if(TimeExpiration!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("timeexpiration",TimeExpiration);
      }
      if(TimeDone!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("timedone",TimeDone);
      }
      if(TimeSetupMsc!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("timesetupmsc",TimeSetupMsc);
      }
      if(PositionId!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("timedonemsc",PositionId);
      }
      if(VolumeInitial!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("volumeinitial",VolumeInitial);
      }
      if(VolumeCurrent!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("volumecurrent",VolumeCurrent);
      }
      if(PriceOpen!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("priceopen",PriceOpen);
      }
      if(StopLoss!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("stoploss",StopLoss);
      }
      if(TakeProfit!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("takeprofit",TakeProfit);
      }
      if(PriceStopLimit!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("pricestoplimit",PriceStopLimit);
      }
     
      
      json+=data+"}";
      Logger::Info("Trade Order Dto","Create Json data successfully");
      return json;
      
   }

};