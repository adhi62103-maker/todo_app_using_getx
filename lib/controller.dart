import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class ToDoControler extends GetxController {
  var todolist = <String>[].obs;
  void add(String todo) {
    if (todo.isNotEmpty) {
      todolist.add(todo);
    }
  }

  void removetodo(int index) {
    todolist.removeAt(index);
  }

  void updateTodo(int index, String changeTodo) {
    if (changeTodo.trim().isEmpty) {
      todolist[index] = changeTodo;
      todolist.refresh();
    }
  }
}
