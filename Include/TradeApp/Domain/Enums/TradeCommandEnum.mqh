
enum TradeSide
{
   BUY            = 0,
   SELL           = 1,
   BUY_LIMIT      = 2,
   SELL_LIMIT     = 3,
   BUY_STOP       = 4,
   SELL_STOP      = 5,
   BUY_STOP_LIMIT = 6,
   SELL_STOP_LIMIT = 7,

};
enum TrailMode
{
    NONE            = 0,
    BREAKEVENT      = 1, // MOVE SL TO ENTRY
    FIXED           = 2,      // MOVE SL WITH FIXED VALUE
    STEP            = 3,       // MOVE SL WITH STEP VALUE
    ATR             = 4,
    SWING           = 5,       // BUY AT LATEST SWING LOW, SELL AT LATEST SWING HIGH
    MA              = 6,          // STOP LOSS FOLLOWING MOVING AVERAGE
    TP_LEVEL        = 7,    // STOP LOSS FOLLOW PERCENTACE
    PARABOLICSAR    = 8 // SL FOLLOWING CHANGING OF SAR, SAR CHANGE, SL=SAR

};

enum TradeCommandStatus
{
    ALL                    = 0,
    EXECUTING              = 1,
    ERROR                  = 2,
    ORDER                  = 3,
    OPEN                   = 4,
    CLOSED                 = 5,
    PARTIAL_CLOSED         = 6,
    CANCELED               = 7,

};
enum TradeType{
   CREATE                  = 0,
   UPDATE                  = 1,
   CLOSE_POSITION          = 2,
   PARTIAL_CLOSE_POSITION  = 3,
   CANCEL                  = 4
};
