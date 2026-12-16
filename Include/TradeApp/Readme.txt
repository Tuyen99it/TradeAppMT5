"tradecommon":
{
  "id": "e89d2f4d-7df0-4b4b-a8ab-47cf9d24f001",
  "type": 0,
  "side": 0,

  "symbolName": "XAUUSD",

  "risk": 1.0,
  "takeProfit": 3400.5,
  "stopLoss": 3385.5,
  "deviation": 10,

  "stopPrice": 3390.0,
  "limitPrice": 3388.5,

  "closeVolume": 0.1,

  "trail": 6,

  "breakEvent": {
    "triggerPoint": 200,
    "lockProfitPoint": 10
  },

  "fixed": {
    "distance": 150
  },

  "step": {
    "startPoint": 100,
    "stepPoint": 20
  },

  "atr": {
    "timeframe": 15,
    "period": 14,
    "multiplier": 2.0
  },

  "swing": {
    "timeframe": 15,
    "lookback": 5
  },

  "ma": {
    "timeframe": 15,
    "period": 20,
    "method": 0,
    "price": 0
  },

  "takeProfits": [
    {
      "price": 3400.0,
      "percentage": 50
    },
    {
      "price": 3415.0,
      "percentage": 30
    },
    {
      "price": 3430.0,
      "percentage": 20
    }
  ],

  "parabolicSar": {
    "step": 0.02,
    "maximum": 0.2
  }
}
"tradetype":
0 = CREATE
1 = UPDATE
2 = CLOSE_POSITION
3 = PARTIAL_CLOSE_POSITION
4 = CANCEL
"tradeside":
0 = BUY
1 = SELL
2 = BUY_LIMIT
3 = SELL_LIMIT
4 = BUY_STOP
5 = SELL_STOP
6 = BUY_STOP_LIMIT
7 = SELL_STOP_LIMIT
"trail mode":
0 = NONE
1 = BREAK_EVENT
2 = FIXED
3 = STEP
4 = ATR
5 = SWING
6 = MA
7 = TAKE_PROFITS
8 = PARABOLIC_SAR
