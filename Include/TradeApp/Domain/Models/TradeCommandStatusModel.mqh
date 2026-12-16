#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
class TradeCommandStatusModel
{
public:
    
       string                    Id;
       TradeCommandStatus        Status;  
       datetime                  Time;
       string                    Message;  
};
