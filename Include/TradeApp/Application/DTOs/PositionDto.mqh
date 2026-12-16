//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include <TradeApp\Application\DTOs\BaseDto.mqh>
#include <TradeApp\Domain\Models\PositionModel.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Infrastructure\Helper\DtoHelper.mqh>
#include <TradeApp\Infrastructure\Helper\JsonHelper.mqh>
#include <JAson.mqh>


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class PositionDto : public BaseDto
  {
private:
   string            GenerateCommond(string data)
     {
      if(StringLen(data)>0)
         return ",";
      return "";
     }
public:
   string            Id;
   string            SymbolName;
   long              Ticket;
   datetime          Time;
   long              TimeMsc;
   datetime          TimeUpdate;
   long              TimeUpdateMsc;
   ENUM_POSITION_TYPE Type;
   long              Magic;
   long              PositionId;
   ENUM_POSITION_REASON Reason;
   double            Volume;
   double            PriceOpen;
   double            StopLoss;
   double            TakeProfit;
   double            PriceCurrent;
   double            Swap;
   double            Profit;

   bool              FromString(CJAVal &root)
     {
      // type
      JsonHelper::ReadString(root,"id",Id);
      JsonHelper::ReadString(root,"symbolname", SymbolName);
      JsonHelper::ReadLong(root,"ticket", Ticket);
      JsonHelper::ReadDateTime(root,"time",Time);
      JsonHelper::ReadLong(root,"timemsc",TimeMsc);
      JsonHelper::ReadDateTime(root,"timeupdate", TimeUpdate);
      JsonHelper::ReadLong(root,"timeupdatemsc", TimeUpdateMsc);
      JsonHelper::ReadEnum(root,"type",Type);

      JsonHelper::ReadLong(root,"magic", Magic);
      JsonHelper::ReadLong(root,"positionid",PositionId);
      JsonHelper::ReadEnum(root,"reason", Reason);
      JsonHelper::ReadDouble(root,"priceopen", PriceOpen);
      JsonHelper::ReadDouble(root,"stoploss",StopLoss);
      JsonHelper::ReadDouble(root,"takeprofit",TakeProfit);
      JsonHelper::ReadDouble(root,"pricecurrent", PriceCurrent);
      JsonHelper::ReadDouble(root,"swap",Swap);
      JsonHelper::ReadDouble(root,"profit",Profit);

      Logger::Info("Position Dto","Parse Position  Dto successfull");
      return true;
     }

   void*             ToModel()
     {
      PositionModel *model=new PositionModel();
      model.Id=Id;
      model.SymbolName=SymbolName;
      model.Ticket=Ticket;
      model.Time=Time;
      model.TimeMsc=TimeMsc;
      model.TimeUpdate=TimeUpdate;
      model.TimeUpdateMsc=TimeUpdateMsc;
      model.Type=Type;
      model.Magic=Magic;
      model.PositionId=PositionId;
      model.Reason=Reason;
      model.Volume=Volume;
      model.PriceOpen=PriceOpen;
      model.StopLoss=StopLoss;
      model.TakeProfit=TakeProfit;
      model.PriceCurrent=PriceCurrent;
      model.Swap=Swap;
      model.Profit=Profit;

      Logger::Info("Position Dto","Parse to Position model successfull");
      return model;
     }

   string            ToJson()
     {
      string json="{";
      string data="";
      if(Id!=NULL||Id!="")
        {
         data+=JsonHelper::JsonFromString("id",Id);
        }
      if(SymbolName!="")
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromString("symbolname",SymbolName);
        }
      if(Ticket!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("ticket",Ticket);
        }
      if(Time!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDateTime("time",Time);
        }
      if(TimeMsc!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("timemsc",TimeMsc);
        }
      if(TimeUpdate!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDateTime("timeupdate",TimeUpdate);
        }
      if(TimeUpdateMsc!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("timeupdatemsc",TimeUpdateMsc);
        }
      if(Type!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("type",Type);
        }
      if(Magic!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("magic",Magic);
        }
      if(PositionId!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromLong("positionid",PositionId);
        }
      if(Reason!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromEnum("reason",Reason);
        }
      if(Volume!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("volume",Volume);
        }
      if(PriceOpen!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("priceopen",PriceOpen);
        }
      if(StopLoss!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("stoploss",StopLoss);
        }
      if(TakeProfit!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("takeprofit",TakeProfit);
        }
      if(PriceCurrent!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("pricecurrent",PriceCurrent);
        }
      if(Swap!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("swap",Swap);
        }
      if(Profit!=NULL)
        {
         data+=GenerateCommond(data)+JsonHelper::JsonFromDouble("profit",Profit);
        }



      json+=data+"}";
      Logger::Info("Trade Position Dto","Create Json data successfully");
      return json;

     }

  };
//+------------------------------------------------------------------+
