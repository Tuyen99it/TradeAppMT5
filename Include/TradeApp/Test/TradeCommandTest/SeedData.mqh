//+------------------------------------------------------------------+
//|                                              TradeCommandSeed.mqh |
//|                        TradeCommandSeed - seed JSON for testing  |
//+------------------------------------------------------------------+
#include <TradeApp\Application\DTOs\BaseDto.mqh>
#include <TradeApp\Domain\Models\TrailingModel.mqh>

class TradeCommandSeed
{
public:

   //+------------------------------------------------------------------+
   //| Returns a JSON string with seed trade commands                   |
   //+------------------------------------------------------------------+
   static string GetTradeCommands()
   {
      return
         "{"
            "\"tradecommands\":["

               // ============================================================
               // BASIC ORDER CASES (no trailing) — side 0..7
               // ============================================================

               // side 0 : market buy
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000000\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // side 1 : market sell
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000001\","
                  "\"type\":0,\"side\":1,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":3600,\"risk\":1.0,\"stoploss\":4200,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // side 2 : buy limit
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000002\","
                  "\"type\":0,\"side\":2,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4500,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":3950,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // side 3 : sell limit
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000003\","
                  "\"type\":0,\"side\":3,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":3600,\"risk\":1.0,\"stoploss\":4200,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":4190,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // side 4 : buy stop
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000004\","
                  "\"type\":0,\"side\":4,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4500,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":4200,\"limitprice\":3950,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // side 5 : sell stop
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000005\","
                  "\"type\":0,\"side\":5,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":3600,\"risk\":1.0,\"stoploss\":4200,"
                  "\"deviation\":20,\"stopprice\":3700,\"limitprice\":4190,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // side 6 : buy stop limit
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000006\","
                  "\"type\":0,\"side\":6,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4500,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":4200,\"limitprice\":4100,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // side 7 : sell stop limit
               "{"
                  "\"id\":\"00000000-0000-0000-0000-000000000007\","
                  "\"type\":0,\"side\":7,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":3600,\"risk\":1.0,\"stoploss\":4200,"
                  "\"deviation\":20,\"stopprice\":3700,\"limitprice\":3940,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // ============================================================
               // TRAILING MODE CASES — side 0, trail 0..8
               // ============================================================

               // trail = 0 : None
               "{"
                  "\"id\":\"11111111-1111-1111-1111-111111111111\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":0,\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 1 : BreakEven
               "{"
                  "\"id\":\"11111111-1111-1111-1111-111111111112\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":1,"
                        "\"breakevent\":{\"trickpoint\":300,\"lockprofitpoint\":50},"
                        "\"fixed\":null,\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 2 : Fixed
               "{"
                  "\"id\":\"99999999-9999-9999-9999-999999999999\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":2,"
                        "\"breakevent\":null,"
                        "\"fixed\":{\"distancepoint\":250},"
                        "\"step\":null,"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 3 : Step
               "{"
                  "\"id\":\"11111111-1111-1111-1111-111111111110\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":3,"
                        "\"breakevent\":null,\"fixed\":null,"
                        "\"step\":{\"startpoint\":200,\"steppoint\":50},"
                        "\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 4 : ATR
               "{"
                  "\"id\":\"12222222-1222-1222-1222-122222222221\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":4,"
                        "\"breakevent\":null,\"fixed\":null,\"step\":null,"
                        "\"atr\":{\"TimeFrame\":15,\"atrperiod\":14,\"multiplier\":2.0},"
                        "\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 5 : Swing
               "{"
                  "\"id\":\"13333333-1333-1333-1333-133333333332\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":5,"
                        "\"breakevent\":null,\"fixed\":null,\"step\":null,\"atr\":null,"
                        "\"swing\":{\"TimeFrame\":60,\"leftbars\":5,\"rightbars\":5,\"maxlookbackbars\":30,\"offsetpoints\":50},"
                        "\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 6 : MA
               "{"
                  "\"id\":\"14444444-1444-1444-1444-144444444443\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":6,"
                        "\"breakevent\":null,\"fixed\":null,\"step\":null,\"atr\":null,\"swing\":null,"
                        "\"ma\":{\"Period\":50,\"TimeFrame\":60,\"method\":1,\"OffsetPoint\":100},"
                        "\"takeprofits\":[],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 7 : TakeProfits
               "{"
                  "\"id\":\"15555555-1555-1555-1555-155555555554\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":7,"
                        "\"breakevent\":null,\"fixed\":null,\"step\":null,\"atr\":null,\"swing\":null,\"ma\":null,"
                        "\"takeprofits\":["
                           "{\"price\":4050,\"percentage\":25},"
                           "{\"price\":4075,\"percentage\":25},"
                           "{\"price\":4100,\"percentage\":50}"
                        "],"
                        "\"parabolicsar\":null"
                     "}"
               "},"

               // trail = 8 : Parabolic SAR
               "{"
                  "\"id\":\"16666666-1666-1666-1666-166666666665\","
                  "\"type\":0,\"side\":0,\"symbolname\":\"XAUUSD\","
                  "\"takeprofit\":4200,\"risk\":1.0,\"stoploss\":3800,"
                  "\"deviation\":20,\"stopprice\":0,\"limitprice\":0,"
                  "\"closevolume\":0,"
                  "\"trailing\":"
                     "{"
                        "\"trail\":8,"
                        "\"breakevent\":null,\"fixed\":null,\"step\":null,\"atr\":null,\"swing\":null,\"ma\":null,\"takeprofits\":[],"
                        "\"parabolicsar\":{\"step\":0.02,\"maximum\":0.2,\"TimeFrame\":15,\"OffsetPoint\":20}"
                     "}"
               "}"

            "]"
         "}";
   }
};