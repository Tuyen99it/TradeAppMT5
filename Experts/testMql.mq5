//+------------------------------------------------------------------+
//|                                                      testMql.mq5 |
//|                                  Copyright 2026, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"


MqlTradeTransaction m_tradeTrasaction;
MqlTradeRequest     m_tradeRequest;
MqlTradeCheckResult m_tradeResult;

//+------------------------------------------------------------------+
//| Expert initialization function                                   |
//+------------------------------------------------------------------+
int OnInit()
  {
//---
   
//---
   return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
//| Expert deinitialization function                                 |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
//---
   
  }
//+------------------------------------------------------------------+
//| Expert tick function                                             |
//+------------------------------------------------------------------+
void OnTick()
  {
//---
   
  }
//+------------------------------------------------------------------+
//| TradeTransaction function                                        |
//+------------------------------------------------------------------+
void OnTradeTransaction(
   const MqlTradeTransaction &trans,
   const MqlTradeRequest &request,
   const MqlTradeResult &result)
{
   Print(TransactionToString(trans));
   Print(RequestToString(request));
   Print(ResultToString(result));
}
//+------------------------------------------------------------------+
string TransactionToString(const MqlTradeTransaction &t)
{
   string s;

   s += "========== MqlTradeTransaction ==========\t;";

   s += StringFormat("type            : %s \t;",EnumToString(t.type));
   s += StringFormat("order           : %I64u \t;", t.order);
   s += StringFormat("deal            : %I64u \t;", t.deal);
   s += StringFormat("position        : %I64u \t;", t.position);
   s += StringFormat("order_type      : %s \t;", EnumToString(t.order_type));
   s += StringFormat("order_state     : %s\t;", EnumToString(t.order_state));
   s += StringFormat("deal_type       : %s\t;", EnumToString(t.deal_type));
   s += StringFormat("time_type       : %s\t;", TimeToString(t.time_type,TIME_DATE|TIME_MINUTES|TIME_SECONDS));

   s += StringFormat("symbol          : %s\t;", t.symbol);

   s += StringFormat("price           : %.5f\t;", t.price);
   s += StringFormat("price_trigger   : %.5f\t;", t.price_trigger);
   s += StringFormat("price_sl        : %.5f\t;", t.price_sl);
   s += StringFormat("price_tp        : %.5f\t;", t.price_tp);
   s += StringFormat("volume          : %.2f\t;", t.volume);

   return s;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string RequestToString(const MqlTradeRequest &r)
{
   string s;

   s += "========== MqlTradeRequest ==========;";

   s += StringFormat("action          : %s\t;", EnumToString(r.action));
   s += StringFormat("magic           : %I64u\t;", r.magic);
   s += StringFormat("order           : %I64u\t;", r.order);
   s += StringFormat("symbol          : %s\t;", r.symbol);

   s += StringFormat("volume          : %.2f\t;", r.volume);
   s += StringFormat("price           : %.5f\t;", r.price);
   s += StringFormat("stoplimit       : %.5f\t;", r.stoplimit);
   s += StringFormat("sl              : %.5f\t;", r.sl);
   s += StringFormat("tp              : %.5f\t;", r.tp);

   s += StringFormat("deviation       : %lu\t;", r.deviation);

   s += StringFormat("type            : %s\t;", EnumToString(r.type));
   s += StringFormat("type_filling    : %s\t;", EnumToString(r.type_filling));
   s += StringFormat("type_time       : %s\t;", EnumToString(r.type_time));

   s += StringFormat("expiration      : %s\t;",
      TimeToString(r.expiration, TIME_DATE | TIME_SECONDS));

   s += StringFormat("comment         : %s\t;", r.comment);

   s += StringFormat("position        : %I64u\t;", r.position);
   s += StringFormat("position_by     : %I64u\t;", r.position_by);

   return s;
}
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string ResultToString(const MqlTradeResult &r)
{
   string s;

   s += "========== MqlTradeResult ==========;";

   s += StringFormat("retcode         : %u\t;", r.retcode);
   s += StringFormat("deal            : %I64u\t;", r.deal);
   s += StringFormat("order           : %I64u\t;", r.order);

   s += StringFormat("volume          : %.2f\t;", r.volume);
   s += StringFormat("price           : %.5f\t;", r.price);
   s += StringFormat("bid             : %.5f\t;", r.bid);
   s += StringFormat("ask             : %.5f\t;", r.ask);

   s += StringFormat("comment         : %s\t;", r.comment);

   s += StringFormat("request_id      : %u\t;", r.request_id);

   return s;
}