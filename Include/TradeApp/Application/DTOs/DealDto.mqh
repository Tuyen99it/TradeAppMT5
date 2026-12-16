#include <TradeApp\Application\DTOs\BaseDto.mqh>
#include <TradeApp\Domain\Models\DealModel.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Infrastructure\Helper\DtoHelper.mqh>
#include <TradeApp\Infrastructure\Helper\JsonHelper.mqh>
#include <JAson.mqh>


class DealDto : public BaseDto
{
   private:
      string GenerateCommond(string data){
         if(StringLen(data)>0) return ",";
         return "";
      }
   public:
      string Id;
      string SymbolName;
      long Ticket;
      long Order;
      datetime Time;
      long TimeMsc;
      ENUM_DEAL_TYPE Type;
      ENUM_DEAL_ENTRY Entry;
      long Magic;
      ENUM_DEAL_REASON Reason;
      long PositionId;
      double Volume;
      double Price;
      double Commission;
      double Swap;
      double Profit;
      double Fee;
      double StopLoss;
      double TakeProfit;

   bool FromString(CJAVal &root)
   {
      // type
      JsonHelper::ReadString(root,"id",Id);
      JsonHelper::ReadString(root,"symbolname", SymbolName);
      JsonHelper::ReadLong(root,"ticket", Ticket);
      JsonHelper::ReadLong(root,"order", Order);
      JsonHelper::ReadDateTime(root,"time",Time);
      JsonHelper::ReadLong(root,"timemsc",TimeMsc);
      JsonHelper::ReadEnum(root,"type",Type);
      JsonHelper::ReadEnum(root,"entry",Entry);
      
     
      JsonHelper::ReadLong(root,"magic", Magic);
      JsonHelper::ReadEnum(root,"reason", Reason);
      JsonHelper::ReadLong(root,"positionid",PositionId);
      JsonHelper::ReadDouble(root,"volume", Volume);
      JsonHelper::ReadDouble(root,"price", Price);
      JsonHelper::ReadDouble(root,"commission", Commission);
      JsonHelper::ReadDouble(root,"swap",Swap);
      JsonHelper::ReadDouble(root,"profit",Profit);
      JsonHelper::ReadDouble(root,"fee",Fee);
      JsonHelper::ReadDouble(root,"stoploss",StopLoss);
      JsonHelper::ReadDouble(root,"takeprofit",TakeProfit);
     

      

      Logger::Info("Deal Dto","Parse Deal  Dto successfull");
      return true;
   }
   
   void* ToModel()
   {
      DealModel *model=new DealModel();
         model.Id=Id;
         model.SymbolName=SymbolName;
         model.Ticket=Ticket;
         model.Order=Order;
         model.Time=Time;
         model.TimeMsc=TimeMsc;
         model.Type=Type;
         model.Entry=Entry;
         model.Magic=Magic;
         model.Reason=Reason;
         model.PositionId=PositionId;
         model.Volume=Volume;
         model.Price=Price;
         model.Commission=Commission;
         model.Swap=Swap;
         model.Profit=Profit;
         model.Fee=Fee;
         model.StopLoss=StopLoss;
         model.TakeProfit=TakeProfit;

  
      Logger::Info("Deal Dto","Parse to Position model successfull");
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
       if(Order!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("ticket",Order);
      }
      if(Time!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDateTime("time",Time);
      }
      if(TimeMsc!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("timemsc",TimeMsc);
      }
      if(Type!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("type",Type);
      }
      if(Entry!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("entry",Entry);
      }
      if(Magic!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("magic",Magic);
      }
      if(Reason!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("reason",Reason);
      }
      if(PositionId!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("positionid",PositionId);
      }
      if(Volume!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("volume",Volume);
      }
      
      if(Price!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("price",Price);
      }
      if(Commission!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("commission",Commission);
      }
      if(Swap!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("swap",Swap);
      }
      if(Profit!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("profit",Profit);
      }
      if(Fee!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("fee",Fee);
      }
      if(TakeProfit!=NULL){
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("takeprofit",TakeProfit);
      }

      
     
     
      
      json+=data+"}";
      Logger::Info("Trade Position Dto","Create Json data successfully");
      return json;
      
   }

};