//+------------------------------------------------------------------+
//|                                                      ProjectName |
//|                                      Copyright 2020, CompanyName |
//|                                       http://www.companyname.net |
//+------------------------------------------------------------------+
#include <TradeApp\Application\Interfaces\IDtoModel.mqh>

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class BaseDto : public IDtoModel
  {

public:

   virtual bool      FromString(string data)
     {
      return false;
     }
   virtual void*     ToModel()
     {
      return NULL;
     }
   virtual string    ToJson()
     {
      return "";
     }

  };
//+------------------------------------------------------------------+
