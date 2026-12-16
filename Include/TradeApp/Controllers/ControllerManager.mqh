//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include <TradeApp\Application\Interfaces\IController.mqh>
class ControllerManager
  {
private:
   IController*      controllers[];
public:
   bool              Add(IController* controller)
     {
      int size =ArraySize(controllers);
      ArrayResize(controllers,size+1);
      controllers[size]=controller;
      return true;
     }
   void              Ontimer()
     {
      int size =ArraySize(controllers);
      for(int i=0; i<size;i++)
        {
         controllers[i].Ontimer();
        }
     }
   void              Execute()
     {
      int size =ArraySize(controllers);
      for(int i=0; i<size;i++)
        {
         controllers[i].Onexecute();
        }
     }
  };
//+------------------------------------------------------------------+
