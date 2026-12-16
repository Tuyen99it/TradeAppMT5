#include  <TradeApp\Application\DTOs\PositionDto.mqh>
class DealModel
{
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

     
};
