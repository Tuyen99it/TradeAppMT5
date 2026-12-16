#include  <TradeApp\Domain\Models\TradeTransactionModel.mqh>
class TradeTransactionQueue
  {
private:
   TradeTransactionModel m_items[];
public:
bool Enqueue( TradeTransactionModel &cmd){
         int size=ArraySize(m_items);
         ArrayResize(m_items,size+1);
         m_items[size]=cmd;
         return true;
      }
      bool Dequeue( TradeTransactionModel &cmd){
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
      
  };
//+------------------------------------------------------------------+
