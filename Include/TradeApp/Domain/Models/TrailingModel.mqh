#include  <TradeApp\Domain\Enums\TradeCommandEnum.mqh>
#include  <TradeApp\Domain\Models\TradeCommandStatusModel.mqh>

class TakeProfitModel{
   public:
      bool  IsClosed;
      double Price;
      double Percentage;
      TakeProfitModel(){
         IsClosed       =  false;
         Price          =  0.00;
         Percentage     =  0.00;
      }
};
class BreakEventTrailingModel{   // when the profit reachs Trigger point, SL move to Entry point
   public:
      double TrickPoint; // điểm kích hoạt
      double LockProfitPoint; // điểm khoá stoplosss
      BreakEventTrailingModel(){
         TrickPoint     =  0.00;
         LockProfitPoint=  0.00;
      }
};
class FixedTrailingModel{
   public:
      double DistancePoint; // when price reachs current price + distance point, ST moves amount of current SL+Distance point
      FixedTrailingModel(){
         DistancePoint     =  0.00;
      }
};
class StepTrailingModel{    // move SL increament instead of continoustly
   public:
      int Count;
      double StartPoint;     // start point of distance trailing point: the amount of price reach to SL change
      double StepPoint ;      // amount SL change
      StepTrailingModel(){
         StartPoint     =   0.00;
         StepPoint      =   0.00;
      }
      
};
class AtrTrailingModel{      // Atr = Average True Range. Uses market volatility to determine trailing distance. how much price moves on average per candle.
   public:    // value of Atr is showed the volatility of the market, if prices is sheer fall, value is high, price is stable at market top or during consolidation, price l

      ENUM_TIMEFRAMES TimeFrame;               
      int AtrPeriod;      // AtrPeriod: the number of candles, Multiplier: he so nhan      
      double Multiplier;   // SL = Current Price - (Atr × Multiplier) ex: SL=3000-(50x2)=2900
      datetime LastTimeUpdate;
      AtrTrailingModel(){
         TimeFrame      = PERIOD_CURRENT;
         AtrPeriod      = 3;
         Multiplier     = 1;
         
      }
};
class SwingTrailingModel   // find the worst point for SL
{                          // swing method is find highest/lowest point in specific timeframe
  public:
     
      ENUM_TIMEFRAMES TimeFrame;
      int LeftBars;
      int RightBars;
      int MaxLookBackBars;
      double OffsetPoints;
      datetime LastTimeUpdate;
      SwingTrailingModel(){
         TimeFrame         = PERIOD_CURRENT;
         LeftBars          = 3;
         RightBars         = 3;
         MaxLookBackBars   =  10;
         OffsetPoints      =  0;
         LastTimeUpdate    =  0;
      }
};
class MaTrailingModel        // Movement Average: calculate average movement and set for SL
{
  public:
       int Period;
       ENUM_TIMEFRAMES TimeFrame;    
       ENUM_MA_METHOD Method;
       ENUM_APPLIED_PRICE Price;
       double OffsetPoint;
       datetime LastTimeUpdate;
       MaTrailingModel(){
         Period         =  5;
         TimeFrame      =  PERIOD_CURRENT;
         Method         =  MODE_SMA;
         Price          =  PRICE_CLOSE;
         OffsetPoint    =  0.00;
         LastTimeUpdate =  0.00;
       }
       
};
class ParabolicSarTrailingModel // SAR-STop and reverse 
{
  public:  
         double Step;
         double Maximum;
         ENUM_TIMEFRAMES TimeFrame;
         double OffsetPoint;
         datetime LastTimeUpdate;
         ParabolicSarTrailingModel(){
            Step              =  0.00;
            Maximum           =  0.00;
            TimeFrame         =  0;
            OffsetPoint       =  0;
            LastTimeUpdate    =  0;
         }
         
};
class TrailingModel{
   public:
       TrailMode Trail; // none/ breakevent/ fixed/ step/ atr/swing/ MA/TakeProfits/Parabolisar
       // trail Model Model
       BreakEventTrailingModel BreakEvent;
       FixedTrailingModel Fixed;
       StepTrailingModel Step;
       AtrTrailingModel Atr;
       SwingTrailingModel Swing;
       MaTrailingModel Ma;
       TakeProfitModel TakeProfits[];
       ParabolicSarTrailingModel ParabolicSar;
       TradeCommandStatus CurrentStatus;
       TrailingModel(TrailMode trail=NONE){
         Trail = trail;
         switch(trail){
            case BREAKEVENT:{
               BreakEvent.TrickPoint=0.0;
               BreakEvent.LockProfitPoint=0.0;
               break;
            }  
            case FIXED:{
               Fixed.DistancePoint=0.0;
               break;
            }
            case STEP:{
               Step.StartPoint=0.0;
               Step.StepPoint =0.0;
               break;
            }
            case ATR:{
               Atr.TimeFrame=PERIOD_CURRENT;
               Atr.AtrPeriod=0.0;
               Atr.Multiplier=0.0;
               break;
            }
            case SWING:{
               Swing.TimeFrame=PERIOD_CURRENT;
               Swing.LeftBars =3;
               Swing.RightBars=3;
               Swing.MaxLookBackBars=5;
               Swing.LastTimeUpdate=0;
            }
            case MA:{
               Ma.TimeFrame=PERIOD_CURRENT;
               Ma.Method=MODE_SMA;
               Ma.Period=0.0;
               Ma.OffsetPoint=0.0;
               Ma.Price=PRICE_CLOSE;
               Ma.LastTimeUpdate=0.0;
               break;
            
            }
            case TP_LEVEL:{
               ArrayResize(TakeProfits,0);
               break;
            }
            case PARABOLICSAR:{
               ParabolicSar.TimeFrame=PERIOD_CURRENT;
               ParabolicSar.Step=0.0;
               ParabolicSar.Maximum=0.0;
               ParabolicSar.OffsetPoint=0.0;
               ParabolicSar.LastTimeUpdate=0.0;
               break;
            }
             
                       
         }
       }
      
};
