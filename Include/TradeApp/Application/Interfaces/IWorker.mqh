class IWorker{
   public:
      virtual void Oninitial()=0;
      virtual void Ontimer()=0;
      virtual void Onexecute()=0;
};