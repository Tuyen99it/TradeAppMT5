#include  <TradeApp\Application\DTOs\OrderDto.mqh>
class OrderModel
{
   public:
      string               Id;
      string               SymbolName;  
      long                 Ticket;
      datetime             TimeSetup;
      ENUM_ORDER_TYPE      Type;// BUY,SELL, BUY_LIMIT, SELL_LIMIT, BUY_STOP, SELL_STOP, BUY_STOP_LIMIT, SELL_STOP_LIMIT
      ENUM_ORDER_STATE     State; // STARTED, PLACED, CANCELED, PARTIAL, FILLED, REJECTED, EXPIRED, REQUEST_ADD, REQUEST_MODIFY, REQUEST_CANCEL
      ENUM_ORDER_REASON    Reason;
      datetime             TimeExpiration;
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
      
};
