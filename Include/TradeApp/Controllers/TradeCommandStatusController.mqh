#include <TradeApp\Application\Interfaces\IHttpClient.mqh>
#include <TradeApp\Application\DTOs\TradeCommandStatusDto.mqh>
#include <TradeApp\Application\Interfaces\IController.mqh>
#include <TradeApp\Infrastructure\Queries\TradeCommandStatusQueue.mqh>
#include <TradeApp\Infrastructure\Mappers\TradeCommandStatusMapper.mqh>

class TradeCommandStatusController:public IController
  {
private:
   ulong                      LastUpdate;
   IHttpClient*                m_httpClient;
   TradeCommandStatusQueue*   m_TradeCommandStatusQueue;
   CJAVal*                    m_root;
   ulong                      m_interval;
   string                     m_controllerName;
   string                     m_modelName;
   TradeCommandStatusDto            m_lastTradeCmdDto;

public:
                     TradeCommandStatusController(IHttpClient &httpClient, TradeCommandStatusQueue &cmdQueue, ulong interval)
     {
      m_httpClient         =&httpClient;
      m_TradeCommandStatusQueue  =&cmdQueue;
      m_controllerName     ="TradeCommandStatus";
      m_modelName          ="TradeCommandStatus";
     }
     void Onintial(){
     }

   void              Ontimer()
     {
      // check timer
      if(GetTickCount64()-LastUpdate<m_interval)
         return;
      Onexecute();
      LastUpdate=GetTickCount();

     }
   void              Onexecute()
     {
     Logger::Info("TradeCommandStatusController","Come to Trade Command Status Controller");
     if(m_TradeCommandStatusQueue.Count()<0){
       Logger::Info("TradeCommandStatusController","Trade Command Status Queue is empty");
       return;
     }
      // get trade transaction list by Trade Command Id
      TradeCommandStatusModel models[];
      if(!m_TradeCommandStatusQueue.DequeueStatusesSameWithTradeCommandId(models)){
          Logger::Error("TradeCommandStatusController","Can not dequeue statuses same Trade command Id");
          return;
      }
      int size = ArraySize(models);
      if(size<=0){
         Logger::Info("TradeCommandStatusController","There is no status");
         return;
      }
      TradeCommandStatusDto dtos[];
      ArrayResize(dtos,size);
      for (int i=0; i<size;i++){
            // convert to Dto
         TradeCommandStatusDto dto;
         TradeCommandStatusMapper::TradeCommandStatusToDto(models[i],dto);
         dtos[i]=dto;
      }
      Logger::Info("TradeCommandStatusController","Convert to array dto successfull");
      if(!PostTradeCommandStatuses(dtos)){
         Logger::Error("TradeCommandStatusController","Can not post array statuses to server");
      }
      
      
      
     }
private:
   bool              PostTradeCommandStatus(TradeCommandStatusDto &dto)
     {
      string id= dto.Id;
      string url ="TradeCommandStatus/"+id;
      string data = dto.ToJson();
      int recode=m_httpClient.Post(url,"",data);
      if(recode!=200)
        {
         string message = "Can not execuate post trade command status . Error code:"+StringFormat("%d",recode);
         Logger::Error("Trade transaction Controller",message);
         return false;
        }
      return true;
     }
     bool PostTradeCommandStatuses(TradeCommandStatusDto &dtos[]){
      string id= dtos[0].Id;
      string url ="TradeCommandStatuses/"+id;
      string data;
      int size = ArraySize(dtos);
      if(size<=0){
         Logger::Info("TradeCommandStatusController","No new data");
         return true;
      }
       data = DtoHelper::ArrayDtoToJson("tradecommandstatuses", dtos);
      
      int recode=m_httpClient.Post(url,"",data);
      if(recode!=200)
        {
         string message = "Can not execuate post trade command status . Error code:"+StringFormat("%d",recode);
         Logger::Error("Trade transaction Controller",message);
         return false;
        }
      return true;
     }
};
//+------------------------------------------------------------------+
