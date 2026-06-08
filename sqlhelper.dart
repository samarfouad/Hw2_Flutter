import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart';

class sqlhelper{
  //انشاء جدول المهام
  static Future<void> createTables(sql.Database database) async {
    await database.execute(
        """CREATE TABLE tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
         title TEXT,
         description TEXT,
         isComplete INTEGER NOT NULL DEFAULT 0,
         createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
          ); """);
  }
//انشاء قاعدة البيانات واضافة بيانات لجدول المهام
  static Future<sql.Database> db() async{
    final dbPath = await sql.getDatabasesPath();
    final path = join(dbPath, "hw2.db"); //اسم قاعدة البيانات
    return sql.openDatabase (
        path,
        version: 1,
        onCreate: (sql.Database database, int version) async{
          await createTables(database);
          await database.insert("tasks", {"title": "samar ", "description": "سمر فؤاد حسن القاضي ", "isComplete": 0});
        }
    );
  }
//لاضافة مهمة جديدة
  static Future<int> createTasks(String title, String description) async{
    final db = await sqlhelper.db();  // الاتصال بقاعدة البيانات
    final data= {"title":title , "description":description};
    return await db.insert("tasks", data,conflictAlgorithm: sql.ConflictAlgorithm.replace
    );
  }
//عرض المهمة حسب ال id تبعها يعني لما يكون نفس اللي تم ادخاله ونحقق الشرط بعرض المهمة
  static Future<List<Map<String, dynamic>>> getTaskId(int id)async{
    final db=await sqlhelper.db(); // الاتصال بقاعدة البيانات
    return await db.query("tasks", where: "id = ?", whereArgs: [id], limit: 1);
  }
//عرض حميع المهام
  static Future<List<Map<String, dynamic>>> getTasks()async{
    final db=await sqlhelper.db(); // الاتصال بقاعدة البيانات
    return await db.query("tasks", orderBy: "id");
  }
//تحديث مهمة محددة لما يتم تحقيق الشرط بتم التجديث
  static Future<int> updateTasks(int id, String title, String description) async{
    final db=await sqlhelper.db(); // الاتصال بقاعدة البيانات
    final data={
      "title":title,
      "description": description
    };
    return await db.update("tasks", data, where: "id=?", whereArgs: [id]);
  }
//حذف مهمة محددة لما يتم تحقيق الشرط بتم حذفها
  static Future<void> deleteTasks (int id) async {
    final db = await sqlhelper.db(); // الاتصال بقاعدة البيانات
    try {
      await db.delete("tasks", where: "id =?", whereArgs: [id]);
    } catch (err) {
      print("Error: $err");
    }
  }
//عشان احدث حالة المهمة (مكتملة أو غير مكتملة)
  static Future<int> updateTaskStatus(int id, int isComplete) async{
    final db=await sqlhelper.db();
    final data={
      "isComplete": isComplete
    };
    return await db.update("tasks", data, where: "id=?", whereArgs: [id]);
  }



}