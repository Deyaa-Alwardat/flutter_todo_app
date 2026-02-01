import 'package:flutter/material.dart';

class Todo extends StatefulWidget {
  const Todo({super.key});

  @override
  State<Todo> createState() => _TodoState();
}

class _TodoState extends State<Todo> {
  List todoList = [];
  String singleValue = "";
  final controller = TextEditingController();

  // Function to add a task
  addList() {
    setState(() {
      todoList.add({"value": singleValue});
    });
  }

  // Function to delete a task with confirmation
  deleteItem(int index) async {
    // Show confirmation dialog
    bool? confirm = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete Task'),
          content: Text('Are you sure you want to delete this task?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false); // Cancel → false
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true); // Delete → true
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );

    // If user confirmed → delete the task
    if (confirm == true) {
      setState(() {
        todoList.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              flex: 90,
              child: ListView.builder(
                itemCount: todoList.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(todoList[index]['value']),
                          IconButton(
                            onPressed: () {
                              deleteItem(index); // Show dialog before delete
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              flex: 10,
              child: Row(
                children: [
                  SizedBox(width: 10),
                  Expanded(
                    flex: 70,
                    child: TextField(
                      maxLength: 30,
                      controller: controller,
                      onChanged: (value) {
                        setState(() {
                          singleValue = value;
                        });
                      },
                      decoration: InputDecoration(hintText: 'Task'),
                    ),
                  ),
                  SizedBox(width: 10),
                  FloatingActionButton(
                    onPressed: () {
                      addList();
                      controller.clear();
                    },
                    child: Text("Add"),
                  ),
                  SizedBox(width: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
