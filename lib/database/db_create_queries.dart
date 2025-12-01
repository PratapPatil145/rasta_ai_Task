class DBCreateQueries {
  String categoryMaster =
      "CREATE TABLE [CategoryMaster]([androidID] INTEGER PRIMARY KEY AUTOINCREMENT,userId TEXT,id TEXT,title TEXT,completed TEXT);";
  String courseList =
      "CREATE TABLE Courses( androidID INTEGER PRIMARY KEY AUTOINCREMENT,title TEXT,description TEXT,category TEXT, number_of_lessons INTEGER,score TEXT, delete_status INTEGER DEFAULT 0);";
}
