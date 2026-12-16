#include  <JAson.mqh>
#include  <TradeApp\Infrastructure\Logging\Logger.mqh>
class DtoHelper{
   public:
      template <typename T>
      static bool ReadDto(CJAVal &root,string key, T &dto, string dtoName){
         if(root[key]==NULL){
            Logger::Info("Dto Helper","Invalid "+dtoName);
            return true;
         }

         if(dto.FromString(root[key])) return true;
         Logger::Error(
           "TradeCommandDto",
           "Cannot convert " + key + " to " + dtoName);
   
         return false;
      }
      
      template <typename T>
      static bool ReadArrayDto(CJAVal &root,string key, T &array[], string dtoArrName){
         if(root[key]==NULL){
            Logger::Info("Dto Helper","Invalid array "+ dtoArrName);
            return true;
         }
         int size=root[key].Size();
         if(size<=0){
            Logger::Info("Dto Helper","Empty "+ dtoArrName);
            return true;
         }
         ArrayResize(array,size);
         for(int i=0;i<size;i++){
            if(!array[i].FromString(root[key][i])){
               Logger::Error("Dto Helper","Can not parse "+ dtoArrName+ " [" + IntegerToString(i) +"]");
               return false;
            }
         }
         return true;
        
      }
      
      template <typename T,typename Dto>
      static bool WriteDto(T &model, Dto &dto){
         T *m = (T*)dto.ToModel();
         if(m==NULL){
            Logger::Error("Dto Helper","Can not parse dto to model ");
            return false;
         }
         model=*m;
         delete m;
         m=NULL;
         Logger::Info("Dto Helper","Write dto successfull");
         return true;
      }
      template <typename T,typename Dto>
      static bool WriteArrayDto(T &models[], Dto &dtos[]){
         // get size dto
         int size =ArraySize(dtos);
         if(size<=0) return true;
         for(int i=0; i<size; i++){
            T *m = (T*)dtos[i].ToModel();
            if(m==NULL){
               Logger::Error("Dto Helper","Can not parse dto to model ");
               return false;
            }
            models[i]=*m;
            delete m;
            m=NULL;
         }
         Logger::Info("Dto Helper","Write array dto successfull");
         return true;
      }
      // Dto to Json
      template<typename T>
      static string DtoToJson(string key,T &dto){
         if(dto.ToJson()==NULL||dto.ToJson()=="") return "";
         return "\""+key+"\":"+dto.ToJson();
      }
      // array dto to Json
      template<typename T>
      static string ArrayDtoToJson(string key, T &dtos[]){
         int size=ArraySize(dtos);
         string json="\""+key+"\":[";
         for( int i=0;i<size;i++){
             json+=dtos[i].ToJson();
             if(i<size-1) json+=",";
         }
         return json+"]";
      }
   
};