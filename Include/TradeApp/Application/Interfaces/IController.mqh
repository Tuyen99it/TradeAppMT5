class IController{
   public:
     virtual void Onintial()=0;
     virtual void Ontimer()=0;
     virtual void Onexecute()=0;// 0 mean class is implemented from IController can not instantiated
};