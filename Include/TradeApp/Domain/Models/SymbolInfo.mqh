class SymbolInfo{
         public:
            string symbol;
            double bid; // use for sell
            double ask; // use for buy
            double point; // minimal price change of symbol 
            double ticksize;// minimal price allowed movement by broker 
            bool CatchSymbolInfo(string symbol, SymbolInfo &model){
               if(!SymbolSelect(symbol,true)){
                  return false;
               }
               model.symbol=symbol;
               model.bid=SymbolInfoDouble(symbol,SYMBOL_BID);
               model.ask=SymbolInfoDouble(symbol,SYMBOL_ASK);
               model.point=SymbolInfoDouble(symbol,SYMBOL_POINT);
               model.ticksize=SymbolInfoDouble(symbol,SYMBOL_TRADE_TICK_SIZE);
               return true;
            }
};