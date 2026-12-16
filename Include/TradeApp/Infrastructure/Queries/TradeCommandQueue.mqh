#include  <TradeApp\Domain\Models\TradeCommandModel.mqh>
class TradeCommandQueue{
   private:
      TradeCommandModel m_items[];
   public:
      bool Enqueue( TradeCommandModel &cmd){
         int size=ArraySize(m_items);
         ArrayResize(m_items,size+1);
         m_items[size]=cmd;
         return true;
      }
      bool Dequeue( TradeCommandModel &cmd){
         int size=ArraySize(m_items);
         if(size<=0) return false;
         cmd=m_items[0];
         for(int i=1;i<size;i++){
            m_items[i-1]=m_items[i];
         }
         ArrayResize(m_items,size-1);
         return true;
         
      }
      
      
      int  Count(){
         return ArraySize(m_items);
      }
      void Clear(){
         ArrayResize(m_items,0);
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
         if(size<=0) return TradeCommandModel();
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
};