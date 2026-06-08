import 'package:flutter/material.dart';
import 'package:untitled7/sqlhelper.dart';

class Addrecord extends StatefulWidget {
  const Addrecord({super.key});

  @override
  State<Addrecord> createState() => _AddrecordState();
}

class _AddrecordState extends State<Addrecord> { //
  TextEditingController titlecontroller= TextEditingController();
  TextEditingController descriptioncontroller= TextEditingController();

  Future<void> _addItem() async { //عشان اخد البيانات اللي بدي اضيفها واخزنها بقاعدة البيانات
    if (titlecontroller.text.isNotEmpty) {
      await sqlhelper.createTasks(
        titlecontroller.text,
        descriptioncontroller.text,
      );
      Navigator.pop(context, "refresh");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Enter the data"),),);
      //ممنوع يكون القيم فارغة يعني لازم تخط بيانات او تلغي الاضافة عشان ما يضيف قيم فارغة
    }
  }
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar (
        title: Text("Add Task"),  //اسم شريط العنوان
        backgroundColor: Colors.orange,  //لون الخلفية للشريط تاع العنوان
      ), // AppBar
      body: Padding (padding: EdgeInsets .all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center, //بحط المغيرات بالوسط
          children: [    //عشان اقدر اضيف اكتر من عنصر يعني widget
            TextField(   //حقل لادخال اسم المهمة
              controller:titlecontroller,
              decoration: InputDecoration(
                  hintText: "title",
                  border: OutlineInputBorder(),
                  labelText: "title"
              ), // InputDecoration
            ),SizedBox(height: 15), // TextField
            TextField(   //حقل لادخال وصف للمهمة
              controller:descriptioncontroller,
              decoration: InputDecoration(
                  hintText: "description",
                  border: OutlineInputBorder(),
                  labelText: "description"
              ), // InputDecoration
            ), SizedBox(height: 15,), // TextField
            ElevatedButton(onPressed:_addItem,   //زر لتنفيذ الاضافة
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: Text("add Task", style: TextStyle(color: Colors.white))) // ElevatedButton
          ],
        ),),
    );
  }
}