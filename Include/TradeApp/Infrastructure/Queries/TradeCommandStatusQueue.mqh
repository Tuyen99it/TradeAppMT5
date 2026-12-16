#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
#include  <TradeApp\Domain\Models\TradeCommandStatusModel.mqh>
class TradeCommandStatusQueue{
   private:
      TradeCommandStatusModel m_items[];
   public:
      bool Enqueue( TradeCommandStatusModel &status){
         int size=ArraySize(m_items);
         ArrayResize(m_items,size+1);
         m_items[size]=status;
         return true;
      }
      bool Dequeue( TradeCommandStatusModel &status){
         int size=ArraySize(m_items);
         if(size<=0) return false;
         status=m_items[0];
         for(int i=1;i<size;i++){
            m_items[i-1]=m_items[i];
         }
         ArrayResize(m_items,size-1);
         return true;
         
      }
      bool DequeueStatusesSameWithTradeCommandId(TradeCommandStatusModel & statuses[]){
         uint size = m_items.Size();
         if(size<=0){
            Logger::Error("TradeCommandStatusQueue","Trade Command Status Queue is empty");
            return false;
         }
         // Reset array
         ArrayResize(statuses,0);
         // initi Array
         ArrayResize(statuses,size); 
         // get first model 
         TradeCommandStatusModel refModel  = m_items[0];
         int write =0;
         for(uint i=0; i<size;i++){
            // get status same with trade command id
            TradeCommandStatusModel model = m_items[i];
            if(model.Id==refModel.Id){
               statuses[write]=model;
               write++;  
            }
            else{
               m_items[i-write]=m_items[i];
            }
         }
         ArrayResize(m_items,size-write);
         ArrayResize(statuses,write);
         return true;
         
      }
      
      int  Count(){
         return ArraySize(m_items);
      }
      void Clear(){
         ArrayResize(m_items,0);
      }
      
};