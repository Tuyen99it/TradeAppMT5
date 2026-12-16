#include <TradeApp\Application\DTOs\BaseDto.mqh>
#include <TradeApp\Application\DTOs\TrailingDto.mqh>
#include <TradeApp\Domain\Models\TradeCommandModel.mqh>
#include <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Infrastructure\Helper\DtoHelper.mqh>
#include <TradeApp\Infrastructure\Helper\JsonHelper.mqh>
#include <JAson.mqh>


class TradeCommandDto : public BaseDto
{
   public:
      
       string Id;
       // trade command action
       TradeType Type; // CREATE, UPDATE, CLOSE_POSITION,PARTIAL_CLOSE_POSITION, CANCEL
       // trade command side
       ENUM_ORDER_TYPE Side; // buy/sell/ buy limit/ sell limit/ buy stop/ sell stop/ buy stop limit/ sell stop limit
       // commond trade information  for create
       string SymbolName;
       double TakeProfit;
       double Risk;
       double StopLoss;
       double Deviation;
       
       // use for order information
       double StopPrice;
       double LimitPrice;
       // trail  Model
       TrailingDto Trailing;      
       // close partial information
       double CloseVolume;
       
   bool FromString(CJAVal &root)
   {
      // type
      JsonHelper::ReadString(root,"id",Id);
      JsonHelper::ReadEnum(root,"type", Type);
      JsonHelper::ReadEnum(root,"side", Side);
      // common
      JsonHelper::ReadString(root,"symbolname", SymbolName);
      JsonHelper::ReadDouble(root,"takeprofit", TakeProfit);
      JsonHelper::ReadDouble(root,"risk", Risk);
      JsonHelper::ReadDouble(root,"stoploss", StopLoss);
      JsonHelper::ReadDouble(root,"deviation", Deviation);
      
      // order information
      JsonHelper::ReadDouble(root,"stopprice", StopPrice);
      JsonHelper::ReadDouble(root,"limitprice", LimitPrice);
      // close partial volume
      JsonHelper::ReadDouble(root,"closvolume", CloseVolume);
      
      if(!DtoHelper::ReadDto(root,"trailing", Trailing,"Trailing dto")) return false;

      
      Logger::Info("TradeCommand Dto","Parse Trade command Dto successfull");
      return true;
   }
   void* ToModel()
   {

      TradeCommandModel *model=new TradeCommandModel();
      model.Id=Id; // go to address storeage and copy data from heap memory to stack ( reference ) memory
      // trade command action
      model.Type=Type; // CREATE, UPDATE, CLOSE_POSITION,PARTIAL_CLOSE_POSITION, CANCEL
      // trade command side
      model.Side=Side; // buy/sell/ buy limit/ sell limit/ buy stop/ sell stop/ buy stop limit/ sell stop limit
      // commond trade information  for create
      model.SymbolName=SymbolName;
      model.TakeProfit=TakeProfit;
      model.Risk=Risk;
      model.StopLoss=StopLoss;
      model.Deviation=Deviation;
      // use for order information
      model.StopPrice=StopPrice;
      model.LimitPrice=LimitPrice;
      // close Volume
      model.CloseVolume=CloseVolume;
      
      // Trailing model
      TrailingModel* trailing = (TrailingModel*)Trailing.ToModel();
      if(trailing!=NULL){
         model.Trailing=*trailing;
         delete trailing;
         trailing =NULL;
      }

      
      
      Logger::Info("TradeCommand Dto","Parse to Trade command model successfull");
      return model;
   }


   
   
   
   string ToJson()
   {
      string json="{";
      if(Id!=NULL||Id!=""){
         json+=JsonHelper::JsonFromString("id",Id);
      }
      if(Type!=NULL){
         json+= "," + JsonHelper::JsonFromEnum("type", Type);
      }
      if(Side!=NULL){
         json+= "," + JsonHelper::JsonFromEnum("side", Side);
      }
      if(SymbolName!=NULL){
         json+= "," + JsonHelper::JsonFromString("symbolname",SymbolName);
      }
      if(Risk!=NULL){
         json+= "," + JsonHelper::JsonFromDouble("risk",Risk);
      }
      if(StopLoss!=NULL){
         json+= "," + JsonHelper::JsonFromDouble("stoploss",StopLoss);
      }
      if(Deviation!=NULL){
         json+= "," + JsonHelper::JsonFromDouble("deviation",Deviation);
      }
      if(TakeProfit!=NULL){
         json+= "," + JsonHelper::JsonFromDouble("takeprofit",TakeProfit);
      }
      if(StopPrice!=NULL){
         json+= "," + JsonHelper::JsonFromDouble("stopprice",StopPrice);
      }
      if(LimitPrice!=NULL){
         json+= "," + JsonHelper::JsonFromDouble("takeprofit",LimitPrice);
      }
      
      string trailingJson=DtoHelper::DtoToJson("trailing", Trailing);
      if(trailingJson.Length()>0) json+= "," + trailingJson;

      json+="}";
      Logger::Info("Trade Command Dto","Create Json data successfully");
      return json;
      
   }

};