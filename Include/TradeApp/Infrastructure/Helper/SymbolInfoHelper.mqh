#include  <TradeApp\Domain\Models\SymbolInfoModel.mqh>
class SymbolInfoHelper{
   bool static GetSymbolInfo(string symbol, SymbolInfoModel &model){
         if(!SymbolSelect(symbol)) return false;   
         model.symbol=symbol;
         model.bid=SymbolInfoDouble(symbol,SYMBOL_BID);
         model.ask=SymbolInfoDouble(symbol,SYMBOL_ASK);
         model.point=SymbolInfoDouble(symbol,SYMBOL_POINT);
         model.ticksize=SymbolInfoDouble(symbol,SYMBOL_TRADE_TICK_SIZE);
         return true;
}
}; 