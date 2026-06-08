import 'package:flutter/material.dart';
import 'package:untitled7/sqlhelper.dart';
import 'AddRecord.dart';
import 'Editerecord.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ));
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isloading =false;
  List<Map<String, dynamic>> _datastorge=[]; //عشان اخزن البيانات الموجودة بقاعدة البيانات
  //عشان يتم تحديث الشاشة وتحميل البيانات
  void _refeeshData() async {
    try {
      setState(() {
        _isloading = true;
      });
      final data = await sqlhelper.getTasks();
      setState(() {
        _datastorge = data;
      });
    } catch (e) {
      print("ERROR: $e");
    } finally {
      setState(() {
        _isloading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _refeeshData();
  }
//حذف عنصر من قاعدة البيانات
  void deletItem(int id) async{
    await sqlhelper.deleteTasks(id);
    _refeeshData();
  }
  //تغيير حالة المهمة (مكتملة أو غير مكتملة)
  void toggleComplete(int id, int currentStatus) async {
    int newStatus = currentStatus == 0 ? 1 : 0;
    await sqlhelper.updateTaskStatus(id, newStatus);
    _refeeshData();
  }
  // إظهار ديالوق للتأكيد قبل عملية الحذف
  void showConfirmDialog(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Note"),
        content: Text("Are you sure?"),
        actions: [
          TextButton(onPressed: (){ Navigator.pop(context); }, child: Text("Cancel")),
          TextButton(onPressed: (){
            deletItem(id);
            Navigator.pop(context);
          }, child: Text("Delete")),//زر لتأكيد الحذف
        ],
      ),
    );
  }

  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar ( //شريط العنوان
      title: Text("To-Do App"),
        backgroundColor: Colors.orange,
      ), // AppBar
      body: _isloading ? //المحتوى
      Center(
        child: CircularProgressIndicator(),
      ):ListView.builder( // Center
          itemCount:_datastorge.length,
          itemBuilder:
              (context, index) => Card(// تغيير لون العنصر حسب حالة المهمة
              color: _datastorge[index]["isComplete"] == 1 ? Colors.green[200] : Colors.orange [200],
            margin: EdgeInsets.all(15),
            child: ListTile(
              title: Text(_datastorge[index]["title"]),
              subtitle: Text(_datastorge[index]["description"]),

              trailing: SizedBox( width: 140, child:
              Row(children: [
//لتحديد المهمة مكتملة او لا
                IconButton (onPressed: () async{
                  toggleComplete(_datastorge[index]["id"], _datastorge[index]["isComplete"]);
                }, icon: Icon(_datastorge[index]["isComplete"] == 1 ? Icons.check_box : Icons.check_box_outline_blank)),
//لتعديل العنصر يعني تعديل الهمة
                IconButton (onPressed: () async{
                  Navigator.push(context, MaterialPageRoute (builder: (context)=>Editerecord(// عشان انتقل لصفحة التعديل
                    id:_datastorge [index] ["id"].toString(),
                  ),
                  ),
                  ).then((value) => _refeeshData());//البيانات اللي بدي ابعتها لصفحة التعديل
                }, icon: Icon(Icons.edit)),
//لحذف مهمة معينة
                IconButton(onPressed: ()=> showConfirmDialog(_datastorge [index] ["id"]), icon: Icon (Icons.delete)),

              ],),),
            ),
          )
      ),
      floatingActionButton: FloatingActionButton (onPressed: () async { // لاضافة مهمة جديدة
        await Navigator.push(context, MaterialPageRoute(builder: (context) => Addrecord())); //عشان انتقل لصفحة الاضافة
        _refeeshData();
      },
        child: Icon(Icons.add), //بنضغط عليها بوديني لصفحة الاضافة
      ), // FloatingActionButton
    );
  }
}



