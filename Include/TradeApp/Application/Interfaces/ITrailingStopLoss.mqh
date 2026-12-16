#include <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include <TradeApp\Domain\Models\TradeCommandModel.mqh>
class ITrailingStopLoss{
   public:
      virtual bool Execute(TradeCommandModel &model) =0;
      virtual TrailMode GetType()=0;
};