#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Domain\Models\TrailingModel.mqh>
#include  <TradeApp\Domain\Models\TradeCommandStatusModel.mqh>
#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
class TradeCommandModel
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
       double Entry;
       double SetupPrice;
       double ClosePrice;
       double Volume;
       TrailingModel Trailing;  
       double CloseVolume;
       TradeCommandStatus CurrentStatus;     
       ulong DealTicket;
       ulong OrderTicket; 
       ulong PositionTicket;
};
