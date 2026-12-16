//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include <TradeApp\Domain\Models\OrderModel.mqh>
#include <TradeApp\Domain\Models\PositionModel.mqh>
#include <TradeApp\Domain\Models\DealModel.mqh>
#include <TradeApp\Domain\Models\TradeCommandStatusModel.mqh>

class TradeTransactionModel
  {
public:
   string            Id;
   ENUM_TRADE_TRANSACTION_TYPE Type;
   TradeCommandStatusModel Status;
   OrderModel        Order;
   PositionModel     Position;
   DealModel         Deal;
   //to Dto

  };
//+------------------------------------------------------------------+
