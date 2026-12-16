#include <TradeApp\Application\Interfaces\Iworker.mqh>
class WorkerManager
  {
private:
   IWorker*      workers[];
public:
   bool              Add(IWorker* worker)
     {
      int size =ArraySize(workers);
      ArrayResize(workers,size+1);
      workers[size]=worker;
      return true;
     }
   void              Ontimer()
     {
      int size =ArraySize(workers);
      for(int i=0; i<size;i++)
        {
         workers[i].Ontimer();
        }
     }
   void              Execute()
     {
      int size =ArraySize(workers);
      for(int i=0; i<size;i++)
        {
         workers[i].Onexecute();
        }
     }
  };
//+------------------------------------------------------------------+
