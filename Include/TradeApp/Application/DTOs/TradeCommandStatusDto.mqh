//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include <TradeApp\Application\DTOs\BaseDto.mqh>
#include <TradeApp\Domain\Models\TradeCommandStatusModel.mqh>
#include <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Infrastructure\Helper\DtoHelper.mqh>
#include <TradeApp\Infrastructure\Helper\JsonHelper.mqh>
#include <JAson.mqh>


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class TradeCommandStatusDto : public BaseDto
  {
public:

   string                    Id;
   TradeCommandStatus        Status;
   datetime                  Time;
   string                    Message;

   bool              FromString(CJAVal &root)
     {
      // type
      JsonHelper::ReadString(root,"id",Id);
      JsonHelper::ReadEnum(root,"status", Status);
      JsonHelper::ReadDateTime(root,"time", Time);
      JsonHelper::ReadString(root,"message", Message);

      Logger::Info("Trade Command Status Dto","Parse Trade Trade Command Status Dto successfull");
      return true;
     }
   void*             ToModel()
     {

      TradeCommandStatusModel* model=new TradeCommandStatusModel();
      model.Id=Id;
      model.Status=Status;
      model.Time=Time;
      model.Message=Message;
      Logger::Info("TradeCommandStatus Dto","Parse to Trade command status model successfull");
      return model;

     }





   string            ToJson()
     {
      string json="{";
      if(Id!=NULL||Id!="")
        {
         json+=JsonHelper::JsonFromString("id",Id);
        }
      if(Status!=NULL)
        {
         json+= "," + JsonHelper::JsonFromEnum("status", Status);
        }

      if(Time!=NULL)
        {
         json+= "," + JsonHelper::JsonFromDateTime("time",Time);
        }
      if(Message!=NULL)
        {
         json+= "," + JsonHelper::JsonFromString("message",Message);
        }

      json+="}";
      Logger::Info("Trade Command Status Dto","Create Json data successfully");
      return json;

     }

  };
//+------------------------------------------------------------------+
