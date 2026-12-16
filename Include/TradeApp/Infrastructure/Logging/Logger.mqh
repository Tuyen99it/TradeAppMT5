#ifndef __LOGGER_MQH__  // the code located here is compiled if the identifier is not currently defined by #define preprocessor directive.
#define __LOGGER_MQH__ // define preprocessor directive

   // enum
   enum LogLevel{
      LOG_DEBUG,
      LOG_INFO,
      LOG_WARNING,
      LOG_ERROR
   };
   
   // class
   class Logger{
      private:
         static bool m_debug;
         static bool m_writeFile;
         static int m_fileHandle;
         static string m_folder;
         static string m_currentFile;
         static string LevelToString( LogLevel level){
            switch (level){
               case LOG_DEBUG: return "DEBUG";
               case LOG_INFO:    return "INFO";
               case LOG_WARNING: return "WARNING";
               case LOG_ERROR:   return "ERROR";
            }
            return "Unknown";     
         }
      public:
         static string GetDate()
         {
            return TimeToString(
               TimeLocal(),
               TIME_DATE
            );
         }
         static string GetDateTime()
         {
            return TimeToString(
               TimeLocal(),
               TIME_DATE|TIME_SECONDS
            );
         }
         static void OpenLogFile()
         {
            FolderCreate("Logs");
            FolderCreate("Logs\\TradeApp");
            string fileName =
               m_folder +
               "\\" +
               GetDate() +
               ".log";
      
      
            if(fileName == m_currentFile)
               return;
      
      
            if(m_fileHandle != INVALID_HANDLE)
               FileClose(m_fileHandle);
      
      
            m_fileHandle = FileOpen(
               fileName,
               FILE_WRITE |
               FILE_TXT |
               FILE_ANSI |
               FILE_SHARE_WRITE
            );
      
      
            if(m_fileHandle != INVALID_HANDLE)
            {
               FileSeek(
                  m_fileHandle,
                  0,
                  SEEK_END
               );
      
               m_currentFile=fileName;
            }
         }
         static void Initialize(bool debug=true, bool writeFile=true){
            m_debug=debug;
            m_writeFile=writeFile;
            m_folder="Logs\\TradeApp";
            m_fileHandle=INVALID_HANDLE;
            m_currentFile="";
            if(m_writeFile) OpenLogFile();
         }
         // shutdown
         static void Shutdown()
         {
            if(m_fileHandle!=INVALID_HANDLE)
               FileClose(m_fileHandle);
         }
         // write
         static void Write( LogLevel level, string tag, string message)
         {
            if(level==LOG_DEBUG && !m_debug)
               return;
            string log=StringFormat(
               "[%s] [%s] [%s] %s",
               TimeToString(TimeLocal(),TIME_DATE|TIME_SECONDS),
               LevelToString(level),
               tag,
               message
            );
            Print(log);
            if(m_fileHandle!=INVALID_HANDLE)
            {
               FileWriteString(
                  m_fileHandle,
                  log+"\r\n"
               );
               // write data to file without close file, if not use it, data is only written from buffer to file when file closed
               FileFlush(m_fileHandle);
            }
         }
         static void Debug(string tag,string msg)
         {
            Write(LOG_DEBUG,tag,msg);
         }
         static void Info(string tag,string msg)
         {
            Write(LOG_INFO,tag,msg);
         }

         static void Warning(string tag,string msg)
         {
            Write(LOG_WARNING,tag,msg);
         }
      
         static void Error(string tag,string msg)
         {
            Write(LOG_ERROR,tag,msg);
         }

   };
  // static initialization

   bool Logger::m_debug=true;
   
   bool Logger::m_writeFile=true;
   
   int Logger::m_fileHandle=INVALID_HANDLE;
   
   string Logger::m_folder="";
   
   string Logger::m_currentFile="";

#endif 