#include  <TradeApp\Application\DTOs\PositionDto.mqh>
class PositionModel
{
   public:
      string Id;
      string SymbolName;
      long Ticket;
      datetime Time;
      long TimeMsc;
      datetime TimeUpdate;
      long TimeUpdateMsc;
      ENUM_POSITION_TYPE Type;
      long Magic;
      long PositionId;
      ENUM_POSITION_REASON Reason;
      double Volume;
      double PriceOpen;
      double StopLoss;
      double TakeProfit;
      double PriceCurrent;
      double Swap;
      double Profit;
     
};
