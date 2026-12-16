#include  <TradeApp\Controllers\ControllerManager.mqh>
#include  <TradeApp\Workers\WorkerManager.mqh>

class Application {
   private:
      ControllerManager* m_controllerManager;
      WorkerManager*     m_workerManager;
      ulong              m_lasttimeUpdate;
      bool               m_isRun;
   public:
      Application(){
         m_controllerManager = new ControllerManager();
         m_workerManager     = new WorkerManager();
         m_isRun             = true;
      }
      ~Application(){
         delete m_controllerManager;
         delete m_workerManager;
         m_controllerManager =NULL;
         m_workerManager     =NULL;
      }
      void AddController(IController &controller){
         Print("Come to Add Controller");
         m_controllerManager.Add(&controller);
      }
      void AddWorker(IWorker &worker){
         Print("Come to add Worker");
         m_workerManager.Add(&worker);
      }
      void SetIsRun(){
         m_isRun =true;
      }
      void Stop(){
         m_isRun=false;
      }
      void Run(){
            while(true){
               Step();
            }
            
         
         
      }  
      void Step(){
      if(!m_isRun) return;
      ulong now = GetTickCount64();
      if(now - m_lasttimeUpdate < 2000) return;
      m_lasttimeUpdate = now;
      m_controllerManager.Execute();
      m_workerManager.Execute();
   }
};