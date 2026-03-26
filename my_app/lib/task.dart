// import 'package:flutter/material.dart';

// class Task {
//   String id;
//   String title;
//   String course;
//   DateTime dueDate;
//   String priority;
//   bool completed;

//   Task({
//     required this.id,
//     required this.title,
//     required this.course,
//     required this.dueDate,
//     required this.priority,
//     this.completed = false,
//   });
// }

// class TaskManager extends StatefulWidget {
//   const TaskManager({Key? key}) : super(key: key);

//   @override
//   State<TaskManager> createState() => _TaskManagerState();
// }

// class _TaskManagerState extends State<TaskManager> {
//   final List<Task> _tasks = [
//     Task(
//       id: '1',
//       title: 'Complete Chapter 5 Reading',
//       course: 'Biology',
//       dueDate: DateTime.now().add(const Duration(days: 4)),
//       priority: 'medium',
//     ),
//     Task(
//       id: '2',
//       title: 'Math Problem Set 12',
//       course: 'Calculus',
//       dueDate: DateTime.now().add(const Duration(days: 2)),
//       priority: 'high',
//     ),
//   ];

//   final _titleController = TextEditingController();
//   final _courseController = TextEditingController();
//   DateTime? _selectedDate;
//   String _selectedPriority = 'medium';

//   Color _getPriorityColor(String priority) {
//     switch (priority) {
//       case 'high':
//         return const Color(0xFFFF6B6B);
//       case 'medium':
//         return const Color(0xFFFFD93D);
//       case 'low':
//         return const Color(0xFF6BCF7F);
//       default:
//         return Colors.grey;
//     }
//   }

//   void _addTask() {
//     if (_titleController.text.isEmpty ||
//         _courseController.text.isEmpty ||
//         _selectedDate == null) {
//       return;
//     }

//     setState(() {
//       _tasks.add(Task(
//         id: DateTime.now().toString(),
//         title: _titleController.text,
//         course: _courseController.text,
//         dueDate: _selectedDate!,
//         priority: _selectedPriority,
//       ));
//       _titleController.clear();
//       _courseController.clear();
//       _selectedDate = null;
//       _selectedPriority = 'medium';
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final sortedTasks = List<Task>.from(_tasks)
//       ..sort((a, b) {
//         if (a.completed != b.completed) return a.completed ? 1 : -1;
//         return a.dueDate.compareTo(b.dueDate);
//       });

//     return Scaffold(
//        appBar: AppBar(
//         iconTheme: const IconThemeData(color: Colors.white),
//         backgroundColor: const Color(0xFF764ba2), // matches your gradient
//         centerTitle: true,
//         elevation: 6,
//         title: const Text(
//           'Smart Student Assistance Dashboard',
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ),

//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Colors.white,
//               Colors.blue.shade50.withOpacity(0.5),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(30),
//           border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 30,
//               offset: const Offset(0, 15),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             // Header with gradient
//             Container(
//               padding: const EdgeInsets.all(24),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     Color(0xFF11998e),
//                     Color(0xFF38ef7d),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(28),
//                   topRight: Radius.circular(28),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
//                     ),
//                     child: const Icon(Icons.task_alt, color: Colors.white, size: 28),
//                   ),
//                   const SizedBox(width: 16),
//                   const Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Assignment Tracker',
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       Text(
//                         'Manage your deadlines',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.white70,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
      
//             // Content
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   children: [
//                     // Add Task Form
//                     Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                           colors: [
//                             const Color(0xFFa8edea).withOpacity(0.3),
//                             const Color(0xFFfed6e3).withOpacity(0.3),
//                           ],
//                         ),
//                         borderRadius: BorderRadius.circular(24),
//                         border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
//                       ),
//                       child: Column(
//                         children: [
//                           TextField(
//                             controller: _titleController,
//                             decoration: InputDecoration(
//                               labelText: 'Assignment Title',
//                               prefixIcon: const Icon(Icons.edit_note, color: Color(0xFF11998e)),
//                               filled: true,
//                               fillColor: Colors.white,
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(16),
//                                 borderSide: BorderSide.none,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           TextField(
//                             controller: _courseController,
//                             decoration: InputDecoration(
//                               labelText: 'Course Name',
//                               prefixIcon: const Icon(Icons.school, color: Color(0xFF11998e)),
//                               filled: true,
//                               fillColor: Colors.white,
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(16),
//                                 borderSide: BorderSide.none,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: InkWell(
//                                   onTap: () async {
//                                     final date = await showDatePicker(
//                                       context: context,
//                                       initialDate: DateTime.now(),
//                                       firstDate: DateTime.now(),
//                                       lastDate: DateTime.now().add(const Duration(days: 365)),
//                                     );
//                                     if (date != null) {
//                                       setState(() => _selectedDate = date);
//                                     }
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.all(18),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(16),
//                                     ),
//                                     child: Row(
//                                       children: [
//                                         const Icon(Icons.calendar_today, color: Color(0xFF11998e)),
//                                         const SizedBox(width: 12),
//                                         Text(
//                                           _selectedDate == null
//                                               ? 'Select Due Date'
//                                               : '${_selectedDate!.month}/${_selectedDate!.day}/${_selectedDate!.year}',
//                                           style: TextStyle(
//                                             color: _selectedDate == null ? Colors.grey : Colors.black87,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(16),
//                                 ),
//                                 child: DropdownButton<String>(
//                                   value: _selectedPriority,
//                                   underline: const SizedBox(),
//                                   items: const [
//                                     DropdownMenuItem(value: 'low', child: Text('🟢 Low')),
//                                     DropdownMenuItem(value: 'medium', child: Text('🟡 Medium')),
//                                     DropdownMenuItem(value: 'high', child: Text('🔴 High')),
//                                   ],
//                                   onChanged: (value) {
//                                     setState(() => _selectedPriority = value!);
//                                   },
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 16),
//                           SizedBox(
//                             width: double.infinity,
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 gradient: const LinearGradient(
//                                   colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
//                                 ),
//                                 borderRadius: BorderRadius.circular(16),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: const Color(0xFF11998e).withOpacity(0.5),
//                                     blurRadius: 12,
//                                     offset: const Offset(0, 6),
//                                   ),
//                                 ],
//                               ),
//                               child: ElevatedButton.icon(
//                                 onPressed: _addTask,
//                                 icon: const Icon(Icons.add_task),
//                                 label: const Text('Add Task', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.transparent,
//                                   foregroundColor: Colors.white,
//                                   shadowColor: Colors.transparent,
//                                   padding: const EdgeInsets.all(18),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
      
//                     const SizedBox(height: 24),
      
//                     // Task List
//                     if (sortedTasks.isEmpty)
//                       Padding(
//                         padding: const EdgeInsets.all(40),
//                         child: Column(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.all(24),
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     Colors.grey.shade200.withOpacity(0.5),
//                                     Colors.grey.shade100.withOpacity(0.5),
//                                   ],
//                                 ),
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(Icons.task_alt, size: 64, color: Colors.grey.shade400),
//                             ),
//                             const SizedBox(height: 16),
//                             Text(
//                               'No assignments yet',
//                               style: TextStyle(color: Colors.grey.shade600, fontSize: 18, fontWeight: FontWeight.w500),
//                             ),
//                           ],
//                         ),
//                       )
//                     else
//                       ...sortedTasks.map((task) => Container(
//                             margin: const EdgeInsets.only(bottom: 16),
//                             decoration: BoxDecoration(
//                               gradient: task.completed
//                                   ? LinearGradient(colors: [Colors.grey.shade200, Colors.grey.shade300])
//                                   : LinearGradient(
//                                       begin: Alignment.topLeft,
//                                       end: Alignment.bottomRight,
//                                       colors: [
//                                         Colors.white,
//                                         _getPriorityColor(task.priority).withOpacity(0.1),
//                                       ],
//                                     ),
//                               borderRadius: BorderRadius.circular(20),
//                               border: Border.all(
//                                 color: task.completed
//                                     ? Colors.grey.shade400
//                                     : _getPriorityColor(task.priority).withOpacity(0.5),
//                                 width: 2,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: task.completed
//                                       ? Colors.black.withOpacity(0.05)
//                                       : _getPriorityColor(task.priority).withOpacity(0.2),
//                                   blurRadius: 12,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             child: ListTile(
//                               contentPadding: const EdgeInsets.all(16),
//                               leading: Container(
//                                 padding: const EdgeInsets.all(4),
//                                 decoration: BoxDecoration(
//                                   gradient: task.completed
//                                       ? LinearGradient(colors: [Colors.grey.shade400, Colors.grey.shade500])
//                                       : LinearGradient(
//                                           colors: [
//                                             _getPriorityColor(task.priority),
//                                             _getPriorityColor(task.priority).withOpacity(0.6),
//                                           ],
//                                         ),
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: IconButton(
//                                   icon: Icon(
//                                     task.completed ? Icons.check_circle : Icons.radio_button_unchecked,
//                                     color: Colors.white,
//                                     size: 28,
//                                   ),
//                                   onPressed: () {
//                                     setState(() => task.completed = !task.completed);
//                                   },
//                                 ),
//                               ),
//                               title: Text(
//                                 task.title,
//                                 style: TextStyle(
//                                   decoration: task.completed ? TextDecoration.lineThrough : null,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   color: task.completed ? Colors.grey : Colors.black87,
//                                 ),
//                               ),
//                               subtitle: Padding(
//                                 padding: const EdgeInsets.only(top: 12),
//                                 child: Wrap(
//                                   spacing: 8,
//                                   runSpacing: 8,
//                                   children: [
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                                       decoration: BoxDecoration(
//                                         gradient: const LinearGradient(
//                                           colors: [Color(0xFF667eea), Color(0xFF764ba2)],
//                                         ),
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       child: Text(
//                                         task.course,
//                                         style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
//                                       ),
//                                     ),
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                                       decoration: BoxDecoration(
//                                         color: _getPriorityColor(task.priority),
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       child: Text(
//                                         task.priority.toUpperCase(),
//                                         style: const TextStyle(
//                                           fontSize: 11,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ),
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                                       decoration: BoxDecoration(
//                                         color: Colors.black.withOpacity(0.05),
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       child: Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           Icon(Icons.calendar_today, size: 12, color: Colors.grey.shade700),
//                                           const SizedBox(width: 4),
//                                           Text(
//                                             '${task.dueDate.month}/${task.dueDate.day}/${task.dueDate.year}',
//                                             style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               trailing: Container(
//                                 decoration: BoxDecoration(
//                                   color: Colors.red.shade50,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: IconButton(
//                                   icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
//                                   onPressed: () {
//                                     setState(() => _tasks.remove(task));
//                                   },
//                                 ),
//                               ),
//                             ),
//                           )),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _titleController.dispose();
//     _courseController.dispose();
//     super.dispose();
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Task {
  String id;
  String title;
  String course;
  DateTime dueDate;
  String priority;
  bool completed;

  Task({
    required this.id,
    required this.title,
    required this.course,
    required this.dueDate,
    required this.priority,
    this.completed = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'course': course,
      'dueDate': dueDate.toIso8601String(),
      'priority': priority,
      'completed': completed,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      course: map['course'],
      dueDate: DateTime.parse(map['dueDate']),
      priority: map['priority'],
      completed: map['completed'],
    );
  }

  String toJson() => json.encode(toMap());
  factory Task.fromJson(String source) => Task.fromMap(json.decode(source));
}

class TaskManager extends StatefulWidget {
  const TaskManager({Key? key}) : super(key: key);

  @override
  State<TaskManager> createState() => _TaskManagerState();
}

class _TaskManagerState extends State<TaskManager> {
  List<Task> _tasks = [];

  final _titleController = TextEditingController();
  final _courseController = TextEditingController();
  DateTime? _selectedDate;
  String _selectedPriority = 'medium';

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? taskList = prefs.getStringList('tasks');
    if (taskList != null) {
      setState(() {
        _tasks = taskList.map((e) => Task.fromJson(e)).toList();
      });
    }
  }

  Future<void> _saveTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> taskList = _tasks.map((task) => task.toJson()).toList();
    await prefs.setStringList('tasks', taskList);
  }

  void _addTask() {
    if (_titleController.text.isEmpty ||
        _courseController.text.isEmpty ||
        _selectedDate == null) return;

    setState(() {
      _tasks.add(Task(
        id: DateTime.now().toString(),
        title: _titleController.text,
        course: _courseController.text,
        dueDate: _selectedDate!,
        priority: _selectedPriority,
      ));
      _titleController.clear();
      _courseController.clear();
      _selectedDate = null;
      _selectedPriority = 'medium';
    });
    _saveTasks();
  }

  void _deleteTask(Task task) {
    setState(() {
      _tasks.remove(task);
    });
    _saveTasks();
  }

  void _toggleCompleted(Task task) {
    setState(() {
      task.completed = !task.completed;
    });
    _saveTasks();
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return const Color(0xFFFF6B6B);
      case 'medium':
        return const Color(0xFFFFD93D);
      case 'low':
        return const Color(0xFF6BCF7F);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final sortedTasks = List<Task>.from(_tasks)
      ..sort((a, b) {
        if (a.completed != b.completed) return a.completed ? 1 : -1;
        return a.dueDate.compareTo(b.dueDate);
      });

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF764ba2),
        centerTitle: true,
        elevation: 6,
        title: const Text(
          'Smart Student Assistance Dashboard',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Colors.blue.shade50.withOpacity(0.5),
            ],
          ),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF11998e),
                    Color(0xFF38ef7d),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.5), width: 2),
                    ),
                    child:
                        const Icon(Icons.task_alt, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Assignment Tracker',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Manage your deadlines',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Add Task Form
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFFa8edea).withOpacity(0.3),
                            const Color(0xFFfed6e3).withOpacity(0.3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.5), width: 2),
                      ),
                      child: Column(
                        children: [
                          TextField(
                            controller: _titleController,
                            decoration: InputDecoration(
                              labelText: 'Assignment Title',
                              prefixIcon: const Icon(Icons.edit_note,
                                  color: Color(0xFF11998e)),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _courseController,
                            decoration: InputDecoration(
                              labelText: 'Course Name',
                              prefixIcon:
                                  const Icon(Icons.school, color: Color(0xFF11998e)),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () async {
                                    final date = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime.now(),
                                      lastDate: DateTime.now()
                                          .add(const Duration(days: 365)),
                                    );
                                    if (date != null) {
                                      setState(() => _selectedDate = date);
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(18),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.calendar_today,
                                            color: Color(0xFF11998e)),
                                        const SizedBox(width: 12),
                                        Text(
                                          _selectedDate == null
                                              ? 'Select Due Date'
                                              : '${_selectedDate!.month}/${_selectedDate!.day}/${_selectedDate!.year}',
                                          style: TextStyle(
                                            color: _selectedDate == null
                                                ? Colors.grey
                                                : Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: DropdownButton<String>(
                                  value: _selectedPriority,
                                  underline: const SizedBox(),
                                  items: const [
                                    DropdownMenuItem(
                                        value: 'low', child: Text('🟢 Low')),
                                    DropdownMenuItem(
                                        value: 'medium', child: Text('🟡 Medium')),
                                    DropdownMenuItem(
                                        value: 'high', child: Text('🔴 High')),
                                  ],
                                  onChanged: (value) {
                                    setState(() => _selectedPriority = value!);
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF11998e).withOpacity(0.5),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ElevatedButton.icon(
                                onPressed: _addTask,
                                icon: const Icon(Icons.add_task),
                                label: const Text('Add Task',
                                    style: TextStyle(
                                        fontSize: 16, fontWeight: FontWeight.bold)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  shadowColor: Colors.transparent,
                                  padding: const EdgeInsets.all(18),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Task List
                    if (sortedTasks.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.grey.shade200.withOpacity(0.5),
                                    Colors.grey.shade100.withOpacity(0.5),
                                  ],
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.task_alt, size: 64, color: Colors.grey.shade400),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No assignments yet',
                              style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      )
                    else
                      ...sortedTasks.map((task) => Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              gradient: task.completed
                                  ? LinearGradient(colors: [Colors.grey.shade200, Colors.grey.shade300])
                                  : LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.white,
                                        _getPriorityColor(task.priority).withOpacity(0.1),
                                      ],
                                    ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: task.completed
                                    ? Colors.grey.shade400
                                    : _getPriorityColor(task.priority).withOpacity(0.5),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: task.completed
                                      ? Colors.black.withOpacity(0.05)
                                      : _getPriorityColor(task.priority).withOpacity(0.2),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16),
                              leading: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  gradient: task.completed
                                      ? LinearGradient(colors: [Colors.grey.shade400, Colors.grey.shade500])
                                      : LinearGradient(
                                          colors: [
                                            _getPriorityColor(task.priority),
                                            _getPriorityColor(task.priority).withOpacity(0.6),
                                          ],
                                        ),
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    task.completed ? Icons.check_circle : Icons.radio_button_unchecked,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                  onPressed: () => _toggleCompleted(task),
                                ),
                              ),
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  decoration: task.completed ? TextDecoration.lineThrough : null,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: task.completed ? Colors.grey : Colors.black87,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        task.course,
                                        style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: _getPriorityColor(task.priority),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        task.priority.toUpperCase(),
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.calendar_today, size: 12, color: Colors.grey.shade700),
                                          const SizedBox(width: 4),
                                          Text(
                                            '${task.dueDate.month}/${task.dueDate.day}/${task.dueDate.year}',
                                            style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              trailing: Container(
                                decoration: BoxDecoration(
                                  color: Colors.red.shade50,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
                                  onPressed: () => _deleteTask(task),
                                ),
                              ),
                            ),
                          )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _courseController.dispose();
    super.dispose();
  }
}
