import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/instance_manager.dart';
import 'package:todo_app_using_getx/controller.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final ToDoControler controler = Get.put(ToDoControler());
    TextEditingController typecontroler = TextEditingController();
    void editBox(int index, String oldTxt) {
      TextEditingController editController = TextEditingController(
        text: oldTxt,
      );
      Get.defaultDialog(
        title: "Edit Text",
        content: TextField(
          controller: editController,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(),
            focusedBorder: OutlineInputBorder(),
          ),
        ),
        textConfirm: "Update",
        textCancel: "Cancel",
        onConfirm: () {
          controler.updateTodo(index, editController.text);
          Get.back();
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "ToDo",
          style: TextStyle(
            color: Colors.black,
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 60,
                  width: 250,
                  child: TextField(
                    controller: typecontroler,
                    decoration: InputDecoration(
                      fillColor: Colors.grey,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                IconButton(
                  onPressed: () {
                    controler.add(typecontroler.text);
                    typecontroler.clear();
                  },
                  icon: Icon(Icons.add, color: Colors.green),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controler.todolist.isEmpty) {
                Text(
                  "No Data Found",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                );
              }
              return ListView.builder(
                itemCount: controler.todolist.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(controler.todolist[index]),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            controler.removetodo(index);
                          },
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                        IconButton(
                          onPressed: () {
                            editBox(index, controler.todolist[index]);
                          },
                          icon: Icon(Icons.edit),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
