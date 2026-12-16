//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#property service
#property copyright "Copyright 2026, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"


MqlTradeTransaction m_tradeTrasaction;
MqlTradeRequest     m_tradeRequest;
MqlTradeCheckResult m_tradeResult;
void OnStart()
  {
//---

  }
//+------------------------------------------------------------------+
void OnTradeTransaction(MqlTradeTransaction m_tradeTrasaction,MqlTradeRequest m_tradeRequest,m_tradeResult)
  {
        Print("Transaction",TradeTrasactionString(m_tradeTrasaction));
        Print("Request",TradeRequestString(m_tradeRequest));
        Print("Result",TradeResultString(m_tradeResult));e
        
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string TradeTrasactionString(MqlTradeTransaction trans)
  {
   string s_trans;
   s_trans+="DEAL"+IntegerToString(trans.deal);
   s_trans+="ORDER"+IntegerToString(trans.order);
   s_trans+="SYMBOL"+trans.symbol;
   s_trans+="TYPE"+EnumToString(trans.type);
   s_trans+="ORDER_TYPE"+EnumToString(trans.order_type);
   s_trans+="ORDER_STATE"+EnumToString(trans.order_state);
   s_trans+="DEAL_TYPE"+EnumToString(trans.deal_type);
   s_trans+="TIME_TYPE"+EnumToString(trans.time_type);
   s_trans+="TIME_EXPIRATION"+TimeToString(trans.time_expiration,TIME_DATE|TIME_MINUTES|TIME_SECONDS);
   s_trans+="PRICE"+DoubleToString(trans.price);
   s_trans+="PRICE_TRIGGER"+DoubleToString(trans.price_trigger);
   s_trans+="PRICE_SL"+DoubleToString(trans.price_sl);
   s_trans+="PRICE_TP"+DoubleToString(trans.price_tp);
   s_trans+="VOLUME"+DoubleToString(trans.volume);
   s_trans+="POSITION"+IntegerToString(trans.position);
   s_trans+="POSITION_BY"+IntegerToString(trans.position_by);
   return s_trans;

  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string TradeRequestString(MqlTradeRequest req)
  {
   string s_req;
   s_req+="ACTION"+EnumToString(req.action);
   s_req+="MAGIC"+IntegerToString(req.magic);
   s_req+="ORDER"+IntegerToString(req.order);
   s_req+="SYMBOL"+req.symbol;
   s_req+="VOLUME"+DoubleToString(req.volume);
   s_req+="PRICE"+DoubleToString(req.price);
   s_req+="STOPLIMIT"+DoubleToString(req.stoplimit);
   s_req+="SL"+DoubleToString(req.sl);
   s_req+="TP"+DoubleToString(req.tp);
   s_req+="DEVIATION"+DoubleToString(req.deviation);
   s_req+="TYPE"+EnumToString(req.type);
   s_req+="TYPE_FILLING"+EnumToString(req.type_filling);
   s_req+="TYPE_TIME"+TimeToString(req.type_time,TIME_DATE|TIME_MINUTES|TIME_SECONDS);
   s_req+="EXPIRATION"+TimeToString(req.expiration,TIME_DATE|TIME_MINUTES|TIME_SECONDS);
   s_req+="COMMENT"+req.comment;
   s_req+="POSITION"+IntegerToString(req.position);
   s_req+="POSITION_BY"+IntegerToString(req.position_by);


  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
string TradeResultString(MqlTradeResult res)
  {
  string s_res;
   s_res+="RETCODE"+IntegerToString(res.retcode);
   s_res+="DEAL"+IntegerToString(res.deal);
   s_res+="ORDER"+IntegerToString(res.order);
   s_res+="VOLUME"+DoubleToString(res.volume);
   s_res+="PRICE"+DoubleToString(res.price);
   s_res+="BID"+DoubleToString(res.bid);
   s_res+="ASK"+DoubleToString(res.ask);
   s_res+="COMMENT"+(res.comment);
   s_res+="REQUEST_ID"+IntegerToString(res.request_id);
   s_res+="RETCODE_EXTERNAL"+IntegerToString(res.retcode_external);
   return s_res;
  }


//+------------------------------------------------------------------+
