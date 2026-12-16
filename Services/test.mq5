//+------------------------------------------------------------------+
//|                                                         test.mq5 |
//|                                  Copyright 2026, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property service
#property copyright "Copyright 2026, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"
//+------------------------------------------------------------------+
//| Service program start function                                   |
//+------------------------------------------------------------------+
void OnStart()
  {
   int arrayA[];

   ArrayResize(arrayA,10);

   arrayA[0]=1;
   arrayA[1]=2;
   arrayA[2]=3;
   arrayA[3]=1;
   arrayA[4]=4;
   arrayA[5]=1;
   arrayA[6]=2;
   arrayA[7]=4;
   arrayA[8]=5;
   arrayA[9]=6;

   int duplicate=0;
   for (int i=0; i<10;i++){
      PlusFine(arrayA[i]);
      Print(arrayA[i]);
   }
   for (int i=0; i<10;i++){
      Print(arrayA[i]);
   }
   int resize =10-duplicate;
   ArrayResize(arrayA,resize);
   int size =ArraySize(arrayA);
   for(int j=0;j<size;j++)
     {
       Print(arrayA[j]);
     }
  }
  void PlusFine(int &number){
   number+=5;
  }
//+------------------------------------------------------------------+
