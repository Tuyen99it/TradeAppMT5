#ifndef __IMODEL_MQH__
   #define __IMODEL_MQH__
   interface IModel{
      public:   
            // Convert DTO to Domain Model, this is dynamic return
            void* ToDtol();
   };
   
#endif 