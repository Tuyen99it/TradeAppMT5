#include  <TradeApp\Domain\Models\PositionModel.mqh>
class PositionService{
   private:
      PositionModel m_models[];
   public:
      int Add(PositionModel &model){
         int size=ArraySize(m_models);
         ArrayResize(m_models,size+1);
         m_models[size]=model;
         return size;
      }
      int Update(PositionModel &model){
         int size=ArraySize(m_models);
         for(int i=0; i<size;i++){
            if(m_models[i].Ticket==model.Ticket){
               m_models[i]=model;
               return i;
            }
         }
         return -1;
      }
      bool Delete(PositionModel &model){
         int size=ArraySize(m_models);
         int found=0;
         for(int i=0; i<size;i++){
            if(m_models[i].Ticket==model.Ticket){
               found=i; 
               break;  
            }
         }
         // resize array
         if(found==0) return false;
         for(found;found<size-1;found++){
            m_models[found]=m_models[found+1];
         }
         ArrayResize(m_models,size-1);
         return true;
        
      }
      int GetByTicket(long ticket, PositionModel &model){
         int size=ArraySize(m_models);
         for(int i=0; i<size;i++){
            if(m_models[i].Ticket==model.Ticket){
               model=m_models[i];
               return i;
            }
         }
         return -1;
      }
      bool GetByIndex(int index,PositionModel &model){
         int size=ArraySize(m_models);
         if(index<0||index>=size) return false;
         model=m_models[index];
         return true;
      }
      bool UpdateByIndex(int index,PositionModel &model){
         int size=ArraySize(m_models);
         if(index<0||index>=size) return false;
         m_models[index]=model;
         return true;
      }
      bool DeleteByIndex(int index){
         int size=ArraySize(m_models);
         if(index<0||index>=size) return false;
         for(index;index<size-1;index++){
            m_models[index]=m_models[index+1];
         }
         ArrayResize(m_models,size-1);
         return true;
      }
      void GetArray(PositionModel &array[]){
         int size=ArraySize(m_models);
         ArrayResize(array,size);
         for(int i=0;i<size;i++){
            array[i]=m_models[i];
         }
         
      }
      
      
};