#include <JAson.mqh>
class JsonHelper{
   public:
      static void ReadDouble(CJAVal &root, string key,double &value){
         if(root[key]!=NULL){
            value=root[key].ToDbl();
         }
      }
      static void ReadString(CJAVal &root,string key, string &value){
         if(root[key]!=NULL){
            value=root[key].ToStr();
         }
      }
      static void ReadInt(CJAVal &root,string key, int &value){
         if(root[key]!=NULL){
           value=(int)root[key].ToInt();
         }
      }
      static void ReadLong(CJAVal &root,string key, long &value){
         if(root[key]!=NULL){
            value=(long) root[key].ToInt();
         }
      }
      static void ReadDateTime(CJAVal &root,string key, datetime &value){
         if(root[key]!=NULL){
            value=StringToTime(root[key].ToStr());
         }
      }
      
      template<typename T>
      static void ReadEnum(CJAVal &root, string key, T &value){
         if(root[key]!=NULL){
            value=(T)root[key].ToInt();
         }
      }
      
      // Double
      static string JsonFromDouble(
         string key,
         double value,
         int digit=2)
      {
         return StringFormat(
            "\"%s\":%e",
            key,value
            
         );
      }
      
      
      // Integer
      static string JsonFromInt(
         string key,
         int value)
      {
         return StringFormat(
            "\"%s\":%d",
            key,
            value
         );
      }
      
      // Integer
      static string JsonFromString(
         string key,
         string value)
      {
         return StringFormat(
            "\"%s\":\"%s\"",
            key,
            value
         );
      }
      // logn
      static string JsonFromLong(
         string key,
         long value)
      {
         return StringFormat(
            "\"%s\":%I64d",
            key,
            value
         );
      }
      // datetime
      static string JsonFromDateTime(
         string key,
         datetime value)
      {
         string date = TimeToString(
            value,
            TIME_DATE | TIME_SECONDS
         );
         return StringFormat(
            "\"%s\":\"%s\"",
            key,date
            
         );
      }
      
      
      // Enum
      template<typename T>
      static string JsonFromEnum(
         string key,
         T value)
      {
         return StringFormat(
            "\"%s\":%d",
            key,
            (int)value
         );
      }
         
         
};
