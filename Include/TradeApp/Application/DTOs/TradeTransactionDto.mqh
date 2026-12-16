//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include <TradeApp\Application\DTOs\OrderDto.mqh>
#include <TradeApp\Application\DTOs\PositionDto.mqh>
#include <TradeApp\Application\DTOs\DealDto.mqh>
#include <TradeApp\Domain\Models\TradeTransactionModel.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Infrastructure\Helper\DtoHelper.mqh>
#include <TradeApp\Infrastructure\Helper\JsonHelper.mqh>
#include <JAson.mqh>


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class TradeTransactionDto : public BaseDto
  {
public:
   string            Id;
   string            TradeCommandId;
   ENUM_TRADE_TRANSACTION_TYPE Type;
   OrderDto                    Order;
   PositionDto                 Position;
   DealDto                     Deal;


   bool              FromString(CJAVal &root)
     {
      // type
      JsonHelper::ReadString(root,"id",Id);
      JsonHelper::ReadEnum(root,"type", Type);
      if(!DtoHelper::ReadDto(root,"order", Order,"order dto"))
         return false;
      if(!DtoHelper::ReadDto(root,"position", Position,"position dto"))
         return false;
      if(!DtoHelper::ReadDto(root,"deal", Deal,"deal dto"))
         return false;
      Logger::Info("TradeTransaction Dto","Parse Trade Transaction  Dto successfull");
      return true;
     }

   void*             ToModel()
     {
      TradeTransactionModel *model=new TradeTransactionModel();
      model.Id          =                       Id;
      model.Type              =                       Type;
      OrderModel* order = (OrderModel*)Order.ToModel();
      if(order!=NULL)
        {
         model.Order=*order;
         delete order;
         order =NULL;
        }
      PositionModel* position = (PositionModel*)Position.ToModel();
      if(position!=NULL)
        {
         model.Position=*position;
         delete position;
         position =NULL;
        }
      DealModel* deal = (DealModel*)Deal.ToModel();
      if(deal!=NULL)
        {
         model.Deal=*deal;
         delete deal;
         deal =NULL;
        }
      Logger::Info("TradeCommand Dto","Parse to Trade command model successfull");
      return model;
     }

   string            ToJson()
     {
      string json="{";
      if(Id!=NULL||Id!="")
        {
         json+=JsonHelper::JsonFromString("id",Id);
        }
      string orderjson=DtoHelper::DtoToJson("order", Order);
      if(orderjson.Length()>0)
         json+= "," + orderjson;
      string positionjson=DtoHelper::DtoToJson("position", Position);
      if(positionjson.Length()>0)
         json+= "," + positionjson;
      string dealjson=DtoHelper::DtoToJson("deal", Deal);
      if(dealjson.Length()>0)
         json+= "," + dealjson;
      json+="}";
      Logger::Info("Trade Transaction Dto","Create Json data successfully");
      return json;

     }

  };
