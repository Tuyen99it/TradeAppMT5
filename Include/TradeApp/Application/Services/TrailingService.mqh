#include  <TradeApp\Application\Interfaces\ITrailingStopLoss.mqh>
#include  <TradeApp\Domain\Models\TradeCommandModel.mqh>

#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class TrailingService{
   private:
      ITrailingStopLoss* m_items[];
   public:
      TrailingService(){
         ArrayResize(m_items,0); 
      }
      ~TrailingService(){
         for(int i = 0; i < ArraySize(m_items); i++)
         {
            if(CheckPointer(m_items[i]) == POINTER_DYNAMIC)
               delete m_items[i];
         }
         ArrayFree(m_items);
      }
      bool Add(ITrailingStopLoss* item){
         if(item == NULL){
            Logger::Error("TrailingService","Can not add new TrailingStopLoss object because object pointer is null");
            return false;
         }
         int size = ArraySize(m_items);
         if(ArrayResize(m_items, size + 1) != size + 1){
            Logger::Error("TrailingService","Can not resize TrailingService list");
            return false;
         }
         m_items[size] = item;
   
         return true;
      }
      bool Delete(ITrailingStopLoss* item){
         if(item == NULL){
            Logger::Error("TrailingService","Can not add new TrailingStopLoss object because object pointer is null");
            return false;
         }
         int size = ArraySize(m_items);
         bool found=false;
         for(int i=0;i<size;i++){
            if(m_items[i]==item){
            
               // resize array
               delete(m_items[i]);
               found=true;
               continue;
            }
            if(found){
               m_items[i-1]=m_items[i];
            }
            
         }
         if(found){
            ArrayResize(m_items,size-1);
            return true;
         }
         else{
            Logger::Error("TrailingService","Can not add new TrailingStopLoss object because object pointer is null");
            return false;
         }
         
      }
      int Count(){
         return ArraySize(m_items);
      }
      bool Execute(TradeCommandModel &model){
         int size = Count();
         if(size<=0){
            Logger::Error("TrailingService","There is no Trailing object in List");
            return false;
         }
         for(int i=0; i<size;i++){
            if(model.Trailing.Trail==TrailMode::NONE){
               Logger::Info("TrailingService","Trailing of objec is None "+EnumToString(model.Trailing.Trail));
               return false;
            }
            if(model.Trailing.Trail==m_items[i].GetType()){
              if(!m_items[i].Execute(model)){
                  Logger::Error("TrailingService","Can not execute trailing stop for "+model.Id +" .Error Code:"+IntegerToString(GetLastError()) );
                  return false;
              }  
              return true;
            }
            
         }
         Logger::Error("TrailingService","Trailing object is not existing in trailing service. There is no trailmode+ " +EnumToString(model.Trailing.Trail));
         return false;
      }
      
};