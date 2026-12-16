#include <TradeApp\Infrastructure\Http\HttpClient.mqh>
#include <TradeApp\Application\DTOs\TradeTransactionDto.mqh>
#include <TradeApp\Application\Interfaces\IController.mqh>
#include <TradeApp\Infrastructure\Queries\TradeTransactionQueue.mqh>
#include <TradeApp\Infrastructure\Mappers\TradeTransactionMapper.mqh>

class TradeTransactionController:public IController
  {
private:
   ulong                      LastUpdate;
   HttpClient*                m_httpClient;
   TradeTransactionQueue*         m_TradeTransactionQueue;
   CJAVal*                    m_root;
   string                     m_controllerName;
   string                     m_modelName;
   ulong                      m_interval;
   TradeTransactionDto            m_lastTradeCmdDto;

public:
                     TradeTransactionController(HttpClient &httpClient, TradeTransactionQueue &cmdQueue)
     {
      m_httpClient         =&httpClient;
      m_TradeTransactionQueue  =&cmdQueue;
      m_controllerName     ="TradeTransaction";
      m_modelName          ="TradeTransaction";
     }

   void              Ontimer()
     {
      // check timer
      if(GetTickCount64()-LastUpdate<m_interval)
         return;
      Onexecute();
      LastUpdate=GetTickCount64();

     }
   void              Onexecute()
     {
      // get trade transaction list by Trade Command Id
      TradeTransactionModel model;
      if(!m_TradeTransactionQueue.Dequeue(model)) return;
      // convert to Dto
      TradeTransactionDto dto;
      TradeTransactionMapper::TradeTransactionModelToDto(model,dto);
      if(!PostTransaction(dto)){
         Logger::Info("TradeTransactionController","Post Trade Transaction Error");
         m_TradeTransactionQueue.Enqueue(model);
      }
      return;
      
     }
private:
   bool              PostTransaction(TradeTransactionDto &dto)
     {
      string id= dto.Id;
      string url ="tradetransaction/"+id;
      string data = dto.ToJson();
      int recode=m_httpClient.Post(url,"",data);
      if(recode!=200)
        {
         string message = "Can not execuate post trade transaction . Error code:"+StringFormat("%d",recode);
         Logger::Error("Trade transaction Controller",message);
         return false;
        }
      return true;
     }
};
//+------------------------------------------------------------------+
