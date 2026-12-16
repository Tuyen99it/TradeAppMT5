#ifndef __MAPPER_MQH__  // the code located here is compiled if the identifier is not currently defined by #define preprocessor directive.
#define __MAPPER_MQH__ // define preprocessor directive
#include  <TradeApp\Application\DTOs\TradeTransactionDto.mqh>
#include  <TradeApp\Application\DTOs\OrderDto.mqh>
#include  <TradeApp\Application\DTOs\PositionDto.mqh>
#include  <TradeApp\Application\DTOs\DealDto.mqh>
#include  <TradeApp\Domain\Models\TradeTransactionModel.mqh>
#include  <TradeApp\Domain\Models\OrderModel.mqh>
#include  <TradeApp\Domain\Models\PositionModel.mqh>
#include  <TradeApp\Domain\Models\DealModel.mqh>
class TradeTransactionMapper{
   public: 
      static void OrderModelToDto(OrderModel &model, OrderDto &dto){
         dto.Id=model.Id;
         dto.SymbolName=model.SymbolName;
         dto.Ticket=model.Ticket;
         dto.TimeSetup=model.TimeSetup;
         dto.Type=model.Type;
         dto.State=model.State;
         dto.Reason=model.Reason;
         dto.TimeExpiration=model.TimeExpiration;
         dto.TimeDone=model.TimeDone;
         dto.TimeSetupMsc=model.TimeSetupMsc;
         dto.TimeDoneMsc=model.TimeDoneMsc;
         dto.PositionId=model.PositionId;
         dto.VolumeInitial=model.VolumeInitial;
         dto.VolumeCurrent=model.VolumeCurrent;
         dto.PriceOpen=model.PriceOpen;
         dto.StopLoss=model.StopLoss;
         dto.TakeProfit=model.TakeProfit;
         dto.PriceStopLimit=model.PriceStopLimit;

      }
       static void PositionModelToDto(PositionModel &model, PositionDto &dto){
         dto.Id=model.Id;
         dto.SymbolName=model.SymbolName;
         dto.Ticket=model.Ticket;
         dto.Time=model.Time;
         dto.TimeMsc=model.TimeMsc;
         dto.TimeUpdate=model.TimeUpdate;
         dto.TimeUpdateMsc=model.TimeUpdateMsc;
         dto.Type=model.Type;
         dto.Magic=model.Magic;
         dto.PositionId=model.PositionId;
         dto.Reason=model.Reason;
         dto.Volume=model.Volume;
         dto.PriceOpen=model.PriceOpen;
         dto.StopLoss=model.StopLoss;
         dto.TakeProfit=model.TakeProfit;
         dto.PriceCurrent=model.PriceCurrent;
         dto.Swap=model.Swap;
         dto.Profit=model.Profit;

      }
      static void DealModelToDto(DealModel &model, DealDto &dto){
         dto.Ticket=model.Ticket;
         dto.Order=model.Order;
         dto.Time=model.Time;
         dto.TimeMsc=model.TimeMsc;
         dto.Type=model.Type;
         dto.Entry=model.Entry;
         dto.Magic=model.Magic;
         dto.Reason=model.Reason;
         dto.PositionId=model.PositionId;
         dto.Volume=model.Volume;
         dto.Price=model.Price;
         dto.Commission=model.Commission;
         dto.Swap=model.Swap;
         dto.Profit=model.Profit;
         dto.Fee=model.Fee;
         dto.StopLoss=model.StopLoss;
         dto.TakeProfit=model.TakeProfit;

      }
      static void TradeTransactionModelToDto(TradeTransactionModel &model, TradeTransactionDto &dto){
         dto.Id=model.Id;
         dto.Type=model.Type;
         TradeTransactionMapper::OrderModelToDto(model.Order,dto.Order);
         TradeTransactionMapper::PositionModelToDto(model.Position,dto.Position);
         TradeTransactionMapper::DealModelToDto(model.Deal,dto.Deal);

      }
};


#endif 