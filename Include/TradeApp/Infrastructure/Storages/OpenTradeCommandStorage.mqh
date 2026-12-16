#include  <TradeApp\Domain\Models\TradeCommandModel.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class OpenTradeCommandStorage
{
   private:
      TradeCommandModel m_items[];
   public:
      bool Add( TradeCommandModel &cmd){
         int size=ArraySize(m_items);
         if(!ArrayResize(m_items,size+1)){
            Logger::Error("OpenTradeCommandStorage","Can not resize OpenTradeCommandStorage");
            return false;
         };
         m_items[size]=cmd;
         return true;
      }
            
      int  Count(){
         return ArraySize(m_items);
      }
      void Clear(){
         ArrayResize(m_items,0);
      }
      bool Delete(TradeCommandModel &cmd){
         int index =FindIndexByDealTicket(cmd.DealTicket);
         if(index==-1) return false;
         return DeleteByIndex(index);
      }    
      int FindIndexByOrderTicket(long orderTicket){
         int size =ArraySize(m_items);
         if(size<=0) return -1;
         for(int i=0;i<size;i++){
            if(m_items[i].OrderTicket==orderTicket){
               return i;
            }
         }
         return -1;
      }
      int FindIndexByDealTicket(long dealTicket){
         int size =ArraySize(m_items);
         if(size<=0) return -1;
         for(int i=0;i<size;i++){
            if(m_items[i].DealTicket==dealTicket){
               return i;
            }
         }
         return -1;
      }
       int FindIndexByCommandId(string id){
         int size =ArraySize(m_items);
         if(size<=0) return -1;
         for(int i=0;i<size;i++){
            if(m_items[i].Id==id){
               return i;
            }
         }
         return -1;
      }
      TradeCommandModel GetByIndex(int index){
         int size =ArraySize(m_items);
         TradeCommandModel model;
         if(size<=0) return model;
         if(index>size||index<0)  return TradeCommandModel();
         return m_items[index];
      }
      bool UpdateByIndex(int index, TradeCommandModel &model){
         int size =ArraySize(m_items);
         if(size<=0) return false;
         if(index>size||index<0) return false;
         m_items[index]=model;
         return true;
      }
      bool DeleteByIndex(int index){
         int size =ArraySize(m_items);
         if(size<=0) return false;
         if(index>size||index<0) return false;
         for(int i=index;i<size-1;i++){
            m_items[i]=m_items[i+1];
         }
         ArrayResize(m_items,size-1);
         return true;
      }
      int GetSize(){
         return ArraySize(m_items);
      }
      bool GetByIndex(int index,TradeCommandModel &model){
         int size =ArraySize(m_items);
         if(size<=0) return false;
         if(index>size||index<0) return false;
         model = m_items[index];
         return true;
      }
};