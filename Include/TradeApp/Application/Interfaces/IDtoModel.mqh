#ifndef __IDTOMODEL_MQH__
   #define __IDTOMODEL_MQH__
   interface IDtoModel{
      public:
            // Convert DTO from string/json
            bool FromString(string data);
         
            // Convert DTO to Domain Model, this is dynamic return
            void* ToModel();
         
            // Convert DTO to string/json
            string ToJson();
            


   };
   
#endif 