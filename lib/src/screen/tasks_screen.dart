import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../models/task.dart';
import '../services/auth_service.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String search = "";

  @override
  Widget build(BuildContext context) {
    final user = authService.currentUser;
    if (user == null) {
      return const Scaffold(body: Center(child: Text('Not logged in')));
    }

    final col = FirebaseFirestore.instance
        .collection('tasks')
        .doc(user.uid)
        .collection('userTasks')
        .orderBy('createdAt', descending: true);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("My Tasks"),
        backgroundColor: const Color(0xFF6A11CB),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search tasks...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) => setState(() => search = val.toLowerCase()),
            ),
          ),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: col.snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                final docs = snapshot.data?.docs ?? [];
                if (docs.isEmpty) {
                  return const Center(
                    child: Text("No tasks yet. Tap + to add."),
                  );
                }

                final tasks = docs
                    .map((d) => TaskModel.fromDoc(d))
                    .where((t) => t.title.toLowerCase().contains(search))
                    .toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: tasks.length,
                  itemBuilder: (context, i) {
                    final t = tasks[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        leading: Checkbox(
                          value: t.isCompleted,
                          activeColor: const Color(0xFF6A11CB),
                          onChanged: (v) async {
                            await FirebaseFirestore.instance
                                .collection('tasks')
                                .doc(user.uid)
                                .collection('userTasks')
                                .doc(t.id)
                                .update({'isCompleted': v});

                            if (v == true) {
                              showDialog(
                                context: context,
                                builder: (_) => Center(
                                  child: Lottie.asset(
                                    'assets/success.json',
                                    width: 150,
                                    repeat: false,
                                  ),
                                ),
                              );
                              await Future.delayed(const Duration(seconds: 2));
                              if (context.mounted) Navigator.pop(context);
                            }
                          },
                        ),
                        title: Text(
                          t.title,
                          style: GoogleFonts.poppins(
                            decoration: t.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: t.isCompleted ? Colors.grey : Colors.black87,
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () =>
                                  _showAddEdit(context, user.uid, existing: t),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => FirebaseFirestore.instance
                                  .collection('tasks')
                                  .doc(user.uid)
                                  .collection('userTasks')
                                  .doc(t.id)
                                  .delete(),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 65),
        child: FloatingActionButton.extended(
          onPressed: () => _showAddEdit(context, user.uid),
          label: const Text('Add Task'),
          icon: const Icon(Icons.add),
          backgroundColor: Colors.white,
        ),
      ),
    );
  }

  void _showAddEdit(BuildContext context, String uid, {TaskModel? existing}) {
    final ctrl = TextEditingController(text: existing?.title ?? '');
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(existing == null ? 'Add Task' : 'Edit Task'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(hintText: 'Task title'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final title = ctrl.text.trim();
              if (title.isEmpty) return;

              final col = FirebaseFirestore.instance
                  .collection('tasks')
                  .doc(uid)
                  .collection('userTasks');

              if (existing == null) {
                await col.add({
                  'title': title,
                  'isCompleted': false,
                  'createdAt': Timestamp.now(),
                  'userId': uid, 
                });
              } else {
                await col.doc(existing.id).update({'title': title});
              }
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
