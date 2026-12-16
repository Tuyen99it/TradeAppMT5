//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include <TradeApp\Application\Interfaces\IHttpClient.mqh>
#include <TradeApp\Application\DTOs\TradeCommandDto.mqh>
#include <TradeApp\Application\Interfaces\IController.mqh>
#include <TradeApp\Infrastructure\Queries\TradeCommandQueue.mqh>
#include <TradeApp\Infrastructure\Queries\TradeCommandStatusQueue.mqh>

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class TradeCommandController:public IController
  {
private:
   ulong             LastUpdate;
   IHttpClient*                m_httpClient;
   TradeCommandQueue*         m_tradeCommandQueue;
   TradeCommandStatusQueue*   m_statusQueue;
   CJAVal                     m_root;
   ulong                      m_interval;
   string                     m_controllerName;
   string                     m_modelName;
   TradeCommandDto            m_lastTradeCmdDto;

public:
                     TradeCommandController(IHttpClient &httpClient, TradeCommandQueue &cmdQueue, TradeCommandStatusQueue &statusQueue,ulong interval)
     {
      m_httpClient         =&httpClient;
      m_tradeCommandQueue  =&cmdQueue;
      m_statusQueue        =&statusQueue;
      m_interval           =interval;
      m_controllerName     ="tradecommand";
      m_modelName          ="tradecommand";
     }

   void              Ontimer()
     {
      // check timer
      if(GetTickCount64()-LastUpdate<m_interval)
         return;
      Onexecute();
      LastUpdate=GetTickCount();

     }
   void Onintial();
   void              Onexecute()
     {
     Logger::Info("TradeCommandController","Come to Trade Command Controller");

       // get pending trade command
      if(!GetPendingTradeCommands())
        {
        Logger::Error("TradeCommandController","Can not get pending Trade command");
        return;
        }
      
      string data =m_httpClient.GetDataString();

      if(data.Length()<=0){
         Logger::Info("TradeCommandController","There is no data from server");
         return;
      }
      Logger::Info("TradeCommandController","Data:"+data);
      if(!ValidateArrayDto(data,m_modelName)){
         Logger::Error("TradeCommandController","Can not validate Array Dto");
         return;
      }
      
      int errsIndex[];

      if(!ConvertToArrayModel(errsIndex)){
         Logger::Error("TradeCommandController","Can not convert ConvertToArrayModel");
         return;
      }
      // retry to create data
      int errsize=ArraySize(errsIndex);
      if(errsize>0)
        {
         // retry 3 lan
         int retry =3;
         if(!RetryConvertToDto(m_root,retry,errsIndex))
           {
            // create status
            int size =ArraySize(errsIndex);
            for(int i=0; i<size;i++)
              {
               TradeCommandStatusModel model;
               string id=m_root[errsIndex[i]]["id"].ToStr();
               model=CreateTradeCommandStatusModel(id,ERROR,"Can not execute trade command due to convert data error");
               if(!m_statusQueue.Enqueue(model))
                  Logger::Error("TradeCommandController","Can not add tradeCommandStatus to Queue");
                  break;
              }

           }
        }
      Logger::Info("TradeCommandController","Passed to Trade Command Controller");
      
     }
private:
   bool              GetPendingTradeCommands()
     {
      string pendingurl ="tradecommand/pending-trade-commands";
      int recode=m_httpClient.Get(pendingurl);
      if(recode!=200)
        {
         string message = "Can not execuate Get Pending Trade Commands. Error code:"+StringFormat("%d",recode);
         Logger::Error("Trade Command Controller",message);
         return false;
        }
      return true;
     }
   bool              ValidateArrayDto(string &data, string modelname)
     {
     Print("Come to Validate");
     
      // deserialize data to json
      if(data==NULL)
        {
         string message = "Can not execuate Validate Dto. Due to data is null";
         Logger::Error("Trade Command Controller",message);
         return false;
        }
      CJAVal root;
      if(!root.Deserialize(data))
        {
         string message = "Can not execuate Validate Dto. Due to data is invalid";
         Logger::Error("Trade Command Controller",message);
         return false;
        }
      if(root["tradecommands"]==NULL)
        {
         string message = "Can not execuate Validate Dto. Due to data is not contain model name";
         Logger::Error("Trade Command Controller",message);
         return false;
        }
        Print("data"+data);
      m_root=root["tradecommands"];
      Print("Passed Validate");
      return true;
     }
   bool              ConvertToArrayModel(int &errorsIndex[])
     {
     Print("Come to ConvertToArray");
      int size = m_root.Size();
      int errSize =0;
      ArrayResize(errorsIndex,errSize);
      if(size<=0){
         Print("size <0");
          return true;
      }
        
      for(int i=0;i<size;i++)
        {
         TradeCommandDto dto;
         if(!dto.FromString(m_root[i]))
           {
            ArrayResize(errorsIndex,errSize+1);
            errorsIndex[errSize]=i;
            continue;
           }
         TradeCommandModel* model = (TradeCommandModel*)dto.ToModel();
         if(model==NULL)
           {
            Print("Can not covert trade command dto to model");
            delete model;
            model =NULL;
            return false;
           }
           
         if(!m_tradeCommandQueue.Enqueue(model))
          {
            ArrayResize(errorsIndex,errSize+1);
            errorsIndex[errSize]=i;
            delete model;
            model =NULL;
            return false;
          }
          TradeCommandStatusModel statusModel=CreateTradeCommandStatusModel(model.Id,EXECUTING,"Data is waiting for executing");
          m_statusQueue.Enqueue(statusModel);
          delete model;
          model=NULL;
        }
        Print("ConvertToArrayModel successfully");
        return true;
     }
   bool              RetryConvertToDto(CJAVal &root,int retry, int &errorsIndex[])
     {
      int errsize = ArraySize(errorsIndex);
      if(errsize<=0)
         return true;

      for(int i=0;i<retry;i++)
        {
         for(int j=0;j<errsize;j++)
           {
            if(errorsIndex[j]==-1)
               continue; // reject successfull retry object
            TradeCommandDto dto;
            if(!dto.FromString(root[errorsIndex[j]]))
              {
               continue;
              }
            TradeCommandModel* model = (TradeCommandModel*)dto.ToModel();
            if(model==NULL)
              {
               return false;
              }
            if(!m_tradeCommandQueue.Enqueue(model))
              {
               ArrayResize(errorsIndex,errsize+1);
               errorsIndex[errsize]=i;
              }
            // if success pass modelErrosIndex[j]=-1
            errorsIndex[j]=-1;
           }

        }
      // remove -1 index and resize array
      int shift =0;
      for(int t=0; t<errsize; t++)
        {
         if(errorsIndex[t]==-1)
           {
            shift++;
           }
         if(t+shift>=errsize)
            break;
         errorsIndex[t]=errorsIndex[t+shift];
        }
      ArrayResize(errorsIndex,errsize-shift);
      if(errsize-shift<=0)
         return true;
      return false;
     }
   TradeCommandStatusModel CreateTradeCommandStatusModel(string id,TradeCommandStatus status, string message)
     {
      TradeCommandStatusModel model;
      model.Id=id;
      model.Status=status;
      model.Time =TimeCurrent();
      model.Message=message;
      return model;
     }
   bool              ValidateNoDublicateTradeCommand(TradeCommandDto &tradeCmdDto, int checktime =1)
     {
      if(tradeCmdDto.Id!=m_lastTradeCmdDto.Id)
        {
         return true;
        }
      if(tradeCmdDto.Type!=m_lastTradeCmdDto.Type)
        {
         return true;
        }
      if(tradeCmdDto.Side!=m_lastTradeCmdDto.Side)
        {
         return true;
        }
      if(tradeCmdDto.SymbolName!=m_lastTradeCmdDto.SymbolName)
        {
         return true;
        }
      if(tradeCmdDto.Risk!=m_lastTradeCmdDto.Risk)
        {
         return true;
        }
      if(tradeCmdDto.StopLoss!=m_lastTradeCmdDto.StopLoss)
        {
         return true;
        }
      if(tradeCmdDto.Deviation!=m_lastTradeCmdDto.Deviation)
        {
         return true;
        }
      if(tradeCmdDto.StopPrice!=m_lastTradeCmdDto.StopPrice)
        {
         return true;
        }
      if(tradeCmdDto.LimitPrice!=m_lastTradeCmdDto.LimitPrice)
        {
         return true;
        }


      if(tradeCmdDto.CloseVolume!=m_lastTradeCmdDto.CloseVolume)
        {
         return true;
        }
      m_lastTradeCmdDto=tradeCmdDto;
      return false;
     }
  };
//+------------------------------------------------------------------+
