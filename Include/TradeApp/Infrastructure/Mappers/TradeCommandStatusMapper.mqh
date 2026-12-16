
#include  <TradeApp\Application\DTOs\TradeCommandStatusDto.mqh>
#include  <TradeApp\Domain\Models\TradeCommandStatusModel.mqh>
class TradeCommandStatusMapper{
   public:
      static void TradeCommandStatusToDto(TradeCommandStatusModel &model, TradeCommandStatusDto &dto){
         dto.Id=model.Id;
         dto.Status=model.Status;
         dto.Time=model.Time;
         dto.Message=model.Message;


      }
       
};


