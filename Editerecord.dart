import 'package:flutter/material.dart';
import 'package:untitled7/sqlhelper.dart';

class Editerecord extends StatefulWidget {
  final String id;
  const Editerecord({super.key,required this.id});//كونستركتور
  @override
  State<Editerecord> createState() => _EditerecordState();
}

class _EditerecordState extends State<Editerecord> {// عشان اجيب البيانات اللي بدي اعدلها واحطها بهدول المتغيرات
  TextEditingController titlecontroller= TextEditingController();
  TextEditingController descriptioncontroller= TextEditingController();
  List<Map<String, dynamic>> _datastorge=[];

  void _refeeshData() async {// بجيب المهمة اللي بدي اعدلها والبيانات لالها
    final data = await sqlhelper.getTasks();
    setState(() {
      _datastorge = data;
    });
  }

  Future<void> _upatedItem()async{// لتعديل المهمة وتنفيذ التعديل اللي انا عدلته
    await sqlhelper.updateTasks(int.parse(widget.id), titlecontroller.text, descriptioncontroller.text);
  }

  Future <void> _getItem()async { //بجيب المهمة وبياناتها للتعديل
    var data1 = await sqlhelper.getTaskId(int.parse(widget.id));
    setState(() {
      titlecontroller.text = data1[0]["title"] as String;
      descriptioncontroller.text = data1 [0]["description"] as String;
    });
  }
  @override
  void initState(){
    super.initState();
    _getItem();
  }

  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar (// شريك العنوان
        title: Text("Edit Task"),//العنوان
        backgroundColor: Colors.orange, //لون الخلفية لشريط العنوان
      ), // AppBar
      body: Padding (padding: EdgeInsets .all(20), //التباعد من حول العناصر
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [  // عشان اقدر اضيف اكتر من عنصر
            TextField(  //الحقل اللي حييجي فيه اسم المهمة اللي بدي اعدلها
              controller:titlecontroller,
              decoration: InputDecoration(
                  hintText: "title",
                  border: OutlineInputBorder(),
                  labelText: "title"
              ), // InputDecoration
            ),SizedBox(height: 15), // TextField
            TextField( //الحقل اللي حييجي فيه وصف المهمة اللي بدي اعدلها
              controller:descriptioncontroller,
              decoration: InputDecoration(
                  hintText: "description",
                  border: OutlineInputBorder(),
                  labelText: "description"
              ), // InputDecoration
            ), SizedBox(height: 15,), // TextField
            ElevatedButton(onPressed: () async { // زر لتنفيذالتعديل
              await _upatedItem();
              Navigator.pop(context,"refresh");
            },
                child: Text("Edite Task")) // ElevatedButton
          ],
        ),),
    );
  }
}



