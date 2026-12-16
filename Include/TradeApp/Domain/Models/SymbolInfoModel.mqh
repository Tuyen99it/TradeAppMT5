class SymbolInfoModel{
         public:
            string symbol;
            double bid; // use for sell
            double ask; // use for buy
            double point; // minimal price change of symbol 
            double ticksize;// minimal price allowed movement by broker 
};