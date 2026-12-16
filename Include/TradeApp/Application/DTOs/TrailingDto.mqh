#include <TradeApp\Application\DTOs\BaseDto.mqh>
#include <TradeApp\Infrastructure\Logging\Logger.mqh>
#include <TradeApp\Infrastructure\Helper\DtoHelper.mqh>
#include <TradeApp\Infrastructure\Helper\JsonHelper.mqh>
#include <TradeApp\Domain\Models\TrailingModel.mqh>

#include <JAson.mqh>

class TakeProfitDto{
   public:
      double Price;
      double Percentage;
      bool FromString(CJAVal &root)
      {
         
         JsonHelper::ReadDouble(root,"price", Price);
         JsonHelper::ReadDouble(root,"percentage", Percentage);   
         Logger::Info("Take Profit Dto","Parse take profit Dto successfull");
         return true;
      }
      void* ToModel()
      {
   
         TakeProfitModel *model=new TakeProfitModel();
         model.Price=Price;
         model.Percentage=Percentage;
         Logger::Info("Take Profit Dto","Parse to TakeProfit model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         if(Price!=NULL){
            json+=JsonHelper::JsonFromDouble("price",Price);
         }
         
         if(Percentage!=NULL){
            json+= "," + JsonHelper::JsonFromDouble("percentage",Percentage);
         }
         json+="}";
         Logger::Info("Take Profit Dto","Create Json data successfully");
         return json;  
      }         
};
class BreakEventDto{   // when the profit reachs Trigger point, SL move to Entry point
   public:
      double TrickPoint; // điểm kích hoạt
      double LockProfitPoint; // điểm khoá stoplosss
      bool FromString(CJAVal &root)
      {
         
         JsonHelper::ReadDouble(root,"trickpoint", TrickPoint);
         JsonHelper::ReadDouble(root,"lockprofitpoint", LockProfitPoint);   
         Logger::Info("BreakEventDto","Parse BreakEventDto successfull");
         return true;
      }
      void* ToModel()
      {
   
         BreakEventTrailingModel *model=new BreakEventTrailingModel();
         model.TrickPoint=TrickPoint;
         model.LockProfitPoint=LockProfitPoint;
         Logger::Info("BreakEventDto","Parse BreakEvent model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         if(TrickPoint!=NULL){
            json+=JsonHelper::JsonFromDouble("trickpoint",TrickPoint);
         }
         
         if(LockProfitPoint!=NULL){
            json+= "," + JsonHelper::JsonFromDouble("lockprofitpoint",LockProfitPoint);
         }
         json+="}";
         Logger::Info("BreakEventDto","Create Json data successfully");
         return json;  
      }        
      
};
class FixedDto{
   public:
      double DistancePoint; // when price reachs current price + distance point, ST moves amount of current SL+Distance point
      bool FromString(CJAVal &root)
      {
         
         JsonHelper::ReadDouble(root,"distancepoint", DistancePoint);
         Logger::Info("FixedDto","Parse FixedDto successfull");
         return true;
      }
      void* ToModel()
      {
   
         FixedTrailingModel *model=new FixedTrailingModel();
         model.DistancePoint=DistancePoint;
         Logger::Info("FixedDto","Parse Fixed trailing model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         if(DistancePoint!=NULL){
            json+=JsonHelper::JsonFromDouble("distancepoint",DistancePoint);
         }
         json+="}";
         Logger::Info("FixedDto","Create Json data successfully");
         return json;  
      }      
      
};
class StepDto{    // move SL increament instead of continoustly
   public:
      double StartPoint;     // start point of distance trailing point: the amount of price reach to SL change
      double StepPoint;      // amount SL change
       bool FromString(CJAVal &root)
      {
         
         JsonHelper::ReadDouble(root,"startpoint", StartPoint);
         JsonHelper::ReadDouble(root,"steppoint", StepPoint);   
         Logger::Info("StepDto","Parse StepDto successfull");
         return true;
      }
      void* ToModel()
      {
   
         StepTrailingModel *model=new StepTrailingModel();
         model.StartPoint=StartPoint;
         model.StepPoint=StepPoint;
         Logger::Info("StepDto","Parse Step model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         if(StartPoint!=NULL){
            json+=JsonHelper::JsonFromDouble("startpoint",StartPoint);
         }
         
         if(StepPoint!=NULL){
            json+= "," + JsonHelper::JsonFromDouble("steppoint",StepPoint);
         }
         json+="}";
         Logger::Info("StepDto","Create Json data successfully");
         return json;  
      }    
      
};
class AtrDto{      // Atr = Average True Range. Uses market volatility to determine trailing distance. how much price moves on average per candle.
   public:
       ENUM_TIMEFRAMES TimeFrame;
       int AtrPeriod;      // AtrPeriod: the number of candles, Multiplier: he so nhan      
       double Multiplier;   // SL = Current Price - (Atr × Multiplier) ex: SL=3000-(50x2)=2900
       
       bool FromString(CJAVal &root)
      {
         JsonHelper::ReadEnum(root,"TimeFrame",TimeFrame);
         JsonHelper::ReadInt(root,"atrperiod", AtrPeriod);
         JsonHelper::ReadDouble(root,"multiplier", Multiplier);   
         Logger::Info("AtrDto","Parse Atr Dto successfull");
         return true;
      }
      void* ToModel()
      {
      
         AtrTrailingModel *model=new AtrTrailingModel();
         model.TimeFrame=TimeFrame;
         model.AtrPeriod=AtrPeriod;
         model.Multiplier=Multiplier;
         Logger::Info("AtrDto","Parse AtrTrailing model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         
         if(TimeFrame!=NULL){
            json+=JsonHelper::JsonFromInt("TimeFrame",TimeFrame);
         }
         if(AtrPeriod!=NULL||AtrPeriod>0){
            json+=JsonHelper::JsonFromInt("atrperiod",AtrPeriod);
         }
         
         if(Multiplier!=NULL){
            json+= "," + JsonHelper::JsonFromDouble("multiplier",Multiplier);
         }
         json+="}";
         Logger::Info("AtrDto","Create Json data successfully");
         return json;  
      }    
       
};
class SwingDto   // find the worst point for SL
{
  public:    
      ENUM_TIMEFRAMES TimeFrame;
      int LeftBars;
      int RightBars;
      int MaxLookBackBars;
      double OffsetPoints;
      
      
      bool FromString(CJAVal &root)
      { 
         JsonHelper::ReadEnum(root,"TimeFrame", TimeFrame);  
         JsonHelper::ReadInt(root,"leftbars", LeftBars); 
         JsonHelper::ReadInt(root,"rightbars", RightBars); 
         JsonHelper::ReadInt(root,"maxlookbackbars", MaxLookBackBars); 
         JsonHelper::ReadDouble(root,"offsetpoints", OffsetPoints); 
         
         Logger::Info("SwingDto","Parse SwingDto successfull");
         return true;
      }
      void* ToModel()
      {
      
         SwingTrailingModel *model=new SwingTrailingModel();
         
         model.TimeFrame=TimeFrame;
         model.LeftBars=LeftBars;
         model.RightBars=RightBars;
         model.MaxLookBackBars=MaxLookBackBars;
         Logger::Info("SwingDto","Parse Swing model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         if(TimeFrame!=NULL){
            json+=JsonHelper::JsonFromInt("timeframe",TimeFrame);
         }
         
         if(LeftBars!=NULL){
            json+= "," + JsonHelper::JsonFromInt("leftbars",LeftBars);
         }
         if(RightBars!=NULL){
            json+= "," + JsonHelper::JsonFromInt("rightbars",RightBars);
         }
         if(MaxLookBackBars!=NULL){
            json+= "," + JsonHelper::JsonFromInt("maxlookbackbars",MaxLookBackBars);
         }
         
         json+="}";
         Logger::Info("SwingDto","Create Json data successfully");
         return json;  
      }    
};
class MaDto        // Movement Average: calculate average movement and set for SL
{
  public:
      int Period;
      ENUM_TIMEFRAMES TimeFrame;    
      ENUM_MA_METHOD Method;
      ENUM_APPLIED_PRICE Price;
      double OffsetPoint;
       
      bool FromString(CJAVal &root)
      {
         
         JsonHelper::ReadInt(root,"Period", Period);
         JsonHelper::ReadEnum(root,"TimeFrame", TimeFrame);  
         JsonHelper::ReadEnum(root,"method", Method);   
         JsonHelper::ReadDouble(root,"OffsetPoint",OffsetPoint);
         Logger::Info("MaDto","Parse MaDto successfull");
         return true;
      }
      void* ToModel()
      {
      
         MaTrailingModel *model=new MaTrailingModel();
         model.Period=Period;
         model.TimeFrame=TimeFrame;
         model.Method=Method;
         model.OffsetPoint=OffsetPoint;
         Logger::Info("MaDto","Parse Ma model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         if(Period!=NULL){
            json+=JsonHelper::JsonFromDouble("Period",Period);
         }
         
         if(TimeFrame!=NULL){
            json+= "," + JsonHelper::JsonFromEnum("TimeFrame",TimeFrame);
         }
         if(Method!=NULL){
            json+= "," + JsonHelper::JsonFromEnum("method",Method);
         }
         if(OffsetPoint!=NULL){
            json+= "," + JsonHelper::JsonFromDouble("OffsetPoint",OffsetPoint);
         }
         json+="}";
         Logger::Info("MaDto","Create Json data successfully");
         return json;  
      } 
};
class ParabolicSarDto // SAR-STop and reverse 
{
  public:
      
      double Step;
      double Maximum;
      ENUM_TIMEFRAMES TimeFrame;
      double OffsetPoint;   
      bool FromString(CJAVal &root)
      {   
         JsonHelper::ReadDouble(root,"step", Step);
         JsonHelper::ReadDouble(root,"maximum", Maximum);  
         JsonHelper::ReadEnum(root,"TimeFrame", TimeFrame);   
         JsonHelper::ReadDouble(root,"OffsetPoint", OffsetPoint);   
         Logger::Info("ParabolicSarDto","Parse ParabolicSarDto successfull");
         return true;
      }
      void* ToModel()
      {
      
         ParabolicSarTrailingModel *model=new ParabolicSarTrailingModel();
         model.Step=Step;
         model.Maximum=Maximum;
         model.TimeFrame=TimeFrame;
         model.OffsetPoint=OffsetPoint;
         Logger::Info("ParabolicSarDto","Parse ParabolicSar model successfull");
         return model;
      }
      string ToJson()
      {
         string json="{";
         if(Step!=NULL){
            json+=JsonHelper::JsonFromDouble("step",Step);
         }
         
         if(Maximum!=NULL){
            json+= "," + JsonHelper::JsonFromEnum("maximum",Maximum);
         }
         if(TimeFrame!=NULL){
            json+= "," + JsonHelper::JsonFromEnum("TimeFrame",TimeFrame);
         }
         if(TimeFrame!=NULL){
            json+= "," + JsonHelper::JsonFromEnum("offsetpoint",OffsetPoint);
         }
         json+="}";
         Logger::Info("MaDto","Create Json data successfully");
         return json;  
      } 
};
class TrailingDto:public BaseDto{
   public:
      TrailMode Trail;
      BreakEventDto   BreakEvent;
      FixedDto         Fixed;
      StepDto          Step;
      AtrDto           Atr;
      SwingDto         Swing;
      MaDto            Ma;
      TakeProfitDto            TakeProfits[];
      ParabolicSarDto  ParabolicSar;
      
      bool FromString(CJAVal &root)
      {
         
         // trail mode information
         JsonHelper::ReadEnum(root,"trail", Trail);
         
         // convert trail Model
         
         if(!DtoHelper::ReadDto(root,"breakevent", BreakEvent,"breakevent dto")) return false;
         if(!DtoHelper::ReadDto(root,"fixed", Fixed,"fixed dto")) return false;
         if(!DtoHelper::ReadDto(root,"step", Step,"step dto")) return false;
         if(!DtoHelper::ReadDto(root,"atr", Atr,"atr dto")) return false;
         if(!DtoHelper::ReadDto(root,"swing", Swing,"swing dto")) return false;
         if(!DtoHelper::ReadDto(root,"ma", Ma,"ma dto")) return false;
          // TakeProfitsb Dto
         if(!DtoHelper::ReadArrayDto(root,"takeprofits", TakeProfits,"take profits dto")) return false;
         if(!DtoHelper::ReadDto(root,"parabolicsar", ParabolicSar,"parabolicsar dto")) return false;
         Logger::Info("Trailing Dto","Parse Trailing Dto successfull");
         return true;
      }
      void* ToModel()
      {
   
         TrailingModel *model=new TrailingModel();
         // trailmode infomations
         model.Trail=Trail; // none/ breakevent/ fixed/ step/ atr/swing/ Ma/TakeProfits/Parabolisar
         
         // breakevent
         BreakEventTrailingModel *breakevent = (BreakEventTrailingModel*)BreakEvent.ToModel();
         if(breakevent!=NULL){
             model.BreakEvent=*breakevent;
            delete breakevent;
            breakevent=NULL;
         }
   
         // Fix model
         FixedTrailingModel *fixed = (FixedTrailingModel*)Fixed.ToModel();
         if(fixed!=NULL){
            model.Fixed=*fixed;
            delete fixed;
            fixed=NULL;
         }
   
         // Step Model
         StepTrailingModel *step = (StepTrailingModel*)Step.ToModel();
         if(step!=NULL){
            model.Step=*step;
            delete step;
            step=NULL;
         }
        
         // Atr Model
         AtrTrailingModel *atr = (AtrTrailingModel*)Atr.ToModel();
         if(atr!=NULL){
             model.Atr=*atr;
            delete atr;
            atr=NULL;
         }
        
         // Swing Model
         SwingTrailingModel *swing = (SwingTrailingModel*)Swing.ToModel();
         if(swing!=NULL){
             model.Swing=*swing;
            delete swing;
            swing=NULL;
         }
        
         // Ma Model
         MaTrailingModel *ma = (MaTrailingModel*)Ma.ToModel();
         if(ma!=NULL){
            model.Ma=*ma;
         delete ma;
         ma=NULL;
         }
         
         //Take profits model
         int takeprofitsSize=ArraySize(TakeProfits);
         ArrayResize(model.TakeProfits,takeprofitsSize);
         for(int i=0;i<takeprofitsSize;i++){
            TakeProfitModel *tp=(TakeProfitModel*)TakeProfits[i].ToModel();
            if(tp!=NULL){
               model.TakeProfits[i]=*tp;
            delete tp;
            tp=NULL;
            }
            
         }
         
         // ParabolicPar model
         ParabolicSarTrailingModel *sar = (ParabolicSarTrailingModel*)ParabolicSar.ToModel();
         if(sar!=NULL){
             model.ParabolicSar=*sar;
            delete sar;
            sar=NULL;
         }
         
         Logger::Info("Trailing Dto","Parse to Trailing model successfull");
         return model;
      }
   
   
      
      
      
      string ToJson()
      {
         string json="{";
         
         if(Trail!=NULL){
            json+= JsonHelper::JsonFromEnum("trail", Trail);
         }
         string breakeventJson=DtoHelper::DtoToJson("breakevent", BreakEvent);
         if(breakeventJson.Length()>0) json+= "," + breakeventJson;
         
         string fixedJson=DtoHelper::DtoToJson("fixed", Fixed);
         if(fixedJson.Length()>0) json+= "," + fixedJson;
         
         string stepJson=DtoHelper::DtoToJson("step", Step);
         if(stepJson.Length()>0) json+= "," + stepJson;
         
         string atrJson=DtoHelper::DtoToJson("atr", Atr);
         if(atrJson.Length()>0) json+= "," + atrJson;
         
         string swingJson=DtoHelper::DtoToJson("swing", Swing);
         if(swingJson.Length()>0) json+= "," + swingJson;
     
         string maJson=DtoHelper::DtoToJson("ma", Ma);
         if(maJson.Length()>0) json+= "," + maJson;
         
         if(TakeProfits.Size()>0){
            int size= ArraySize(TakeProfits);
            if(size>0) json+= "," + DtoHelper::ArrayDtoToJson("takeprofits", TakeProfits);
            
         }
         
         string sarJson=DtoHelper::DtoToJson("parabolicsar", ParabolicSar);
         if(sarJson.Length()>0) json+= "," + sarJson;
         json+="}";
         Logger::Info("Trade Command Dto","Create Json data successfully");
         return json;
         
      }

};
