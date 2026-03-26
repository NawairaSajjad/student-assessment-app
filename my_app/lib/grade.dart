// import 'package:flutter/material.dart';

// class GradeItem {
//   String id;
//   String name;
//   double grade;
//   double weight;

//   GradeItem({
//     required this.id,
//     required this.name,
//     required this.grade,
//     required this.weight,
//   });
// }

// class GradeCalculator extends StatefulWidget {
//   const GradeCalculator({Key? key}) : super(key: key);

//   @override
//   State<GradeCalculator> createState() => _GradeCalculatorState();
// }

// class _GradeCalculatorState extends State<GradeCalculator> {
//   final List<GradeItem> _items = [
//     GradeItem(id: '1', name: 'Midterm Exam', grade: 85, weight: 30),
//     GradeItem(id: '2', name: 'Assignments', grade: 92, weight: 40),
//   ];

//   final _nameController = TextEditingController();
//   final _gradeController = TextEditingController();
//   final _weightController = TextEditingController();

//   void _addItem() {
//     if (_nameController.text.isEmpty ||
//         _gradeController.text.isEmpty ||
//         _weightController.text.isEmpty) {
//       return;
//     }

//     final grade = double.tryParse(_gradeController.text);
//     final weight = double.tryParse(_weightController.text);

//     if (grade == null || weight == null || grade < 0 || grade > 100 || weight <= 0) {
//       return;
//     }

//     setState(() {
//       _items.add(GradeItem(
//         id: DateTime.now().toString(),
//         name: _nameController.text,
//         grade: grade,
//         weight: weight,
//       ));
//       _nameController.clear();
//       _gradeController.clear();
//       _weightController.clear();
//     });
//   }

//   double get _totalWeight => _items.fold(0, (sum, item) => sum + item.weight);
  
//   double get _currentGrade {
//     if (_totalWeight == 0) return 0;
//     final weightedSum = _items.fold(0.0, (sum, item) => sum + (item.grade * item.weight));
//     return weightedSum / _totalWeight;
//   }

//   String _getLetterGrade(double grade) {
//     if (grade >= 93) return 'A';
//     if (grade >= 90) return 'A-';
//     if (grade >= 87) return 'B+';
//     if (grade >= 83) return 'B';
//     if (grade >= 80) return 'B-';
//     if (grade >= 77) return 'C+';
//     if (grade >= 73) return 'C';
//     if (grade >= 70) return 'C-';
//     if (grade >= 60) return 'D';
//     return 'F';
//   }

//   Color _getGradeColor(double grade) {
//     if (grade >= 90) return const Color(0xFF56ab2f);
//     if (grade >= 80) return const Color(0xFF4facfe);
//     if (grade >= 70) return const Color(0xFFffd93d);
//     if (grade >= 60) return const Color(0xFFff9a3c);
//     return const Color(0xFFff6b6b);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//        appBar: AppBar(
//         backgroundColor: const Color(0xFF764ba2),
//         centerTitle: true,
//         elevation: 6,
//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//         ),
//         title: const Text(
//           "Smart Student Assistance",
//           style: TextStyle(
//             fontSize: 26,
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
//               Colors.purple.shade50.withOpacity(0.5),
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
//             // Header
//             Container(
//               padding: const EdgeInsets.all(24),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     Color(0xFF667eea),
//                     Color(0xFF764ba2),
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
//                     child: const Icon(Icons.stars, color: Colors.white, size: 28),
//                   ),
//                   const SizedBox(width: 16),
//                   const Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Grade Calculator',
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       Text(
//                         'Track your academic progress',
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
//                     // Add Item Form
//                     Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                           colors: [
//                             const Color(0xFFe0c3fc).withOpacity(0.3),
//                             const Color(0xFF8ec5fc).withOpacity(0.3),
//                           ],
//                         ),
//                         borderRadius: BorderRadius.circular(24),
//                         border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
//                       ),
//                       child: Column(
//                         children: [
//                           TextField(
//                             controller: _nameController,
//                             decoration: InputDecoration(
//                               labelText: 'Item Name',
//                               prefixIcon: const Icon(Icons.label, color: Color(0xFF667eea)),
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
//                                 child: TextField(
//                                   controller: _gradeController,
//                                   keyboardType: TextInputType.number,
//                                   decoration: InputDecoration(
//                                     labelText: 'Grade (%)',
//                                     prefixIcon: const Icon(Icons.percent, color: Color(0xFF667eea)),
//                                     filled: true,
//                                     fillColor: Colors.white,
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                       borderSide: BorderSide.none,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: TextField(
//                                   controller: _weightController,
//                                   keyboardType: TextInputType.number,
//                                   decoration: InputDecoration(
//                                     labelText: 'Weight (%)',
//                                     prefixIcon: const Icon(Icons.scale, color: Color(0xFF667eea)),
//                                     filled: true,
//                                     fillColor: Colors.white,
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                       borderSide: BorderSide.none,
//                                     ),
//                                   ),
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
//                                   colors: [Color(0xFF667eea), Color(0xFF764ba2)],
//                                 ),
//                                 borderRadius: BorderRadius.circular(16),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: const Color(0xFF667eea).withOpacity(0.5),
//                                     blurRadius: 12,
//                                     offset: const Offset(0, 6),
//                                   ),
//                                 ],
//                               ),
//                               child: ElevatedButton.icon(
//                                 onPressed: _addItem,
//                                 icon: const Icon(Icons.add),
//                                 label: const Text('Add Item', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
      
//                     // Items List
//                     if (_items.isNotEmpty) ...[
//                       ..._items.map((item) => Container(
//                             margin: const EdgeInsets.only(bottom: 16),
//                             padding: const EdgeInsets.all(20),
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 begin: Alignment.topLeft,
//                                 end: Alignment.bottomRight,
//                                 colors: [
//                                   Colors.white,
//                                   _getGradeColor(item.grade).withOpacity(0.1),
//                                 ],
//                               ),
//                               borderRadius: BorderRadius.circular(20),
//                               border: Border.all(
//                                 color: _getGradeColor(item.grade).withOpacity(0.3),
//                                 width: 2,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: _getGradeColor(item.grade).withOpacity(0.2),
//                                   blurRadius: 12,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         item.name,
//                                         style: const TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 18,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 12),
//                                       Row(
//                                         children: [
//                                           Container(
//                                             padding: const EdgeInsets.symmetric(
//                                               horizontal: 16,
//                                               vertical: 8,
//                                             ),
//                                             decoration: BoxDecoration(
//                                               gradient: LinearGradient(
//                                                 colors: [
//                                                   _getGradeColor(item.grade),
//                                                   _getGradeColor(item.grade).withOpacity(0.7),
//                                                 ],
//                                               ),
//                                               borderRadius: BorderRadius.circular(12),
//                                             ),
//                                             child: Text(
//                                               '${item.grade.toStringAsFixed(1)}%',
//                                               style: const TextStyle(
//                                                 fontSize: 14,
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.bold,
//                                               ),
//                                             ),
//                                           ),
//                                           const SizedBox(width: 12),
//                                           Container(
//                                             padding: const EdgeInsets.symmetric(
//                                               horizontal: 16,
//                                               vertical: 8,
//                                             ),
//                                             decoration: BoxDecoration(
//                                               color: Colors.grey.shade200,
//                                               borderRadius: BorderRadius.circular(12),
//                                             ),
//                                             child: Text(
//                                               'Weight: ${item.weight.toStringAsFixed(0)}%',
//                                               style: TextStyle(
//                                                 fontSize: 13,
//                                                 color: Colors.grey.shade800,
//                                                 fontWeight: FontWeight.w600,
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     color: Colors.red.shade50,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: IconButton(
//                                     icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
//                                     onPressed: () {
//                                       setState(() => _items.remove(item));
//                                     },
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           )),
      
//                       const SizedBox(height: 24),
      
//                       // Current Grade Display
//                       Container(
//                         padding: const EdgeInsets.all(32),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                             colors: [
//                               _getGradeColor(_currentGrade),
//                               _getGradeColor(_currentGrade).withOpacity(0.7),
//                               Colors.purple.shade400,
//                             ],
//                           ),
//                           borderRadius: BorderRadius.circular(28),
//                           boxShadow: [
//                             BoxShadow(
//                               color: _getGradeColor(_currentGrade).withOpacity(0.6),
//                               blurRadius: 30,
//                               offset: const Offset(0, 15),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Row(
//                                   children: [
//                                     Icon(Icons.trending_up, color: Colors.white, size: 28),
//                                     SizedBox(width: 12),
//                                     Text(
//                                       'Current Grade',
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 20,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 16,
//                                     vertical: 8,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white.withOpacity(0.3),
//                                     borderRadius: BorderRadius.circular(16),
//                                     border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
//                                   ),
//                                   child: Text(
//                                     'Total: ${_totalWeight.toStringAsFixed(0)}%',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 28),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text(
//                                   _currentGrade.toStringAsFixed(2),
//                                   style: const TextStyle(
//                                     fontSize: 72,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.white,
//                                     shadows: [
//                                       Shadow(
//                                         color: Colors.black26,
//                                         offset: Offset(2, 2),
//                                         blurRadius: 4,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const Padding(
//                                   padding: EdgeInsets.only(bottom: 16),
//                                   child: Text(
//                                     '%',
//                                     style: TextStyle(
//                                       fontSize: 36,
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 28),
//                                 Container(
//                                   padding: const EdgeInsets.all(20),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(20),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black.withOpacity(0.2),
//                                         blurRadius: 16,
//                                         offset: const Offset(0, 8),
//                                       ),
//                                     ],
//                                   ),
//                                   child: Text(
//                                     _getLetterGrade(_currentGrade),
//                                     style: TextStyle(
//                                       fontSize: 56,
//                                       fontWeight: FontWeight.bold,
//                                       color: _getGradeColor(_currentGrade),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             if (_totalWeight != 100) ...[
//                               const SizedBox(height: 20),
//                               Container(
//                                 padding: const EdgeInsets.all(16),
//                                 decoration: BoxDecoration(
//                                   color: Colors.orange.withOpacity(0.3),
//                                   borderRadius: BorderRadius.circular(16),
//                                   border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
//                                 ),
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     const Icon(Icons.warning_amber, color: Colors.white, size: 20),
//                                     const SizedBox(width: 12),
//                                     Text(
//                                       'Total weight is ${_totalWeight > 100 ? 'over' : 'under'} 100%',
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ],
//                         ),
//                       ),
//                     ] else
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
//                               child: Icon(Icons.calculate, size: 64, color: Colors.grey.shade400),
//                             ),
//                             const SizedBox(height: 16),
//                             Text(
//                               'Add grade items to calculate',
//                               style: TextStyle(color: Colors.grey.shade600, fontSize: 18, fontWeight: FontWeight.w500),
//                             ),
//                           ],
//                         ),
//                       ),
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
//     _nameController.dispose();
//     _gradeController.dispose();
//     _weightController.dispose();
//     super.dispose();
//   }
//  }
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class GradeItem {
  String id;
  String name;
  double grade;
  double weight;

  GradeItem({
    required this.id,
    required this.name,
    required this.grade,
    required this.weight,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'grade': grade,
        'weight': weight,
      };

  factory GradeItem.fromJson(Map<String, dynamic> json) => GradeItem(
        id: json['id'],
        name: json['name'],
        grade: json['grade'],
        weight: json['weight'],
      );
}

class GradeCalculator extends StatefulWidget {
  const GradeCalculator({Key? key}) : super(key: key);

  @override
  State<GradeCalculator> createState() => _GradeCalculatorState();
}

class _GradeCalculatorState extends State<GradeCalculator> {
  final List<GradeItem> _items = [];
  final _nameController = TextEditingController();
  final _gradeController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final String? itemsString = prefs.getString('grade_items');
    if (itemsString != null) {
      final List<dynamic> jsonList = jsonDecode(itemsString);
      setState(() {
        _items.addAll(jsonList.map((e) => GradeItem.fromJson(e)));
      });
    }
  }

  Future<void> _saveItems() async {
    final prefs = await SharedPreferences.getInstance();
    final String itemsString =
        jsonEncode(_items.map((e) => e.toJson()).toList());
    await prefs.setString('grade_items', itemsString);
  }

  void _addItem() {
    if (_nameController.text.isEmpty ||
        _gradeController.text.isEmpty ||
        _weightController.text.isEmpty) {
      return;
    }

    final grade = double.tryParse(_gradeController.text);
    final weight = double.tryParse(_weightController.text);

    if (grade == null || weight == null || grade < 0 || grade > 100 || weight <= 0) {
      return;
    }

    setState(() {
      _items.add(GradeItem(
        id: DateTime.now().toString(),
        name: _nameController.text,
        grade: grade,
        weight: weight,
      ));
      _nameController.clear();
      _gradeController.clear();
      _weightController.clear();
    });

    _saveItems();
  }

  void _removeItem(GradeItem item) {
    setState(() {
      _items.remove(item);
    });
    _saveItems();
  }

  double get _totalWeight => _items.fold(0, (sum, item) => sum + item.weight);

  double get _currentGrade {
    if (_totalWeight == 0) return 0;
    final weightedSum =
        _items.fold(0.0, (sum, item) => sum + (item.grade * item.weight));
    return weightedSum / _totalWeight;
  }

  String _getLetterGrade(double grade) {
    if (grade >= 93) return 'A';
    if (grade >= 90) return 'A-';
    if (grade >= 87) return 'B+';
    if (grade >= 83) return 'B';
    if (grade >= 80) return 'B-';
    if (grade >= 77) return 'C+';
    if (grade >= 73) return 'C';
    if (grade >= 70) return 'C-';
    if (grade >= 60) return 'D';
    return 'F';
  }

  Color _getGradeColor(double grade) {
    if (grade >= 90) return const Color(0xFF56ab2f);
    if (grade >= 80) return const Color(0xFF4facfe);
    if (grade >= 70) return const Color(0xFFffd93d);
    if (grade >= 60) return const Color(0xFFff9a3c);
    return const Color(0xFFff6b6b);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF764ba2),
        centerTitle: true,
        elevation: 6,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text(
          "Smart Student Assistance",
          style: TextStyle(
            fontSize: 26,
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
              Colors.purple.shade50.withOpacity(0.5),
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
                    Color(0xFF667eea),
                    Color(0xFF764ba2),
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
                      border:
                          Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                    ),
                    child: const Icon(Icons.stars, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Grade Calculator',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Track your academic progress',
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
                    // Add Item Form
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFFe0c3fc).withOpacity(0.3),
                            const Color(0xFF8ec5fc).withOpacity(0.3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border:
                            Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                      ),
                      child: Column(
                        children: [
                          TextField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: 'Item Name',
                              prefixIcon:
                                  const Icon(Icons.label, color: Color(0xFF667eea)),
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
                                child: TextField(
                                  controller: _gradeController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Grade (%)',
                                    prefixIcon: const Icon(Icons.percent,
                                        color: Color(0xFF667eea)),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: _weightController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Weight (%)',
                                    prefixIcon: const Icon(Icons.scale,
                                        color: Color(0xFF667eea)),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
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
                                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF667eea).withOpacity(0.5),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ElevatedButton.icon(
                                onPressed: _addItem,
                                icon: const Icon(Icons.add),
                                label: const Text('Add Item',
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
                    // Items List
                    if (_items.isNotEmpty) ...[
                      ..._items.map((item) => Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.white,
                                  _getGradeColor(item.grade).withOpacity(0.1),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: _getGradeColor(item.grade).withOpacity(0.3),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _getGradeColor(item.grade).withOpacity(0.2),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  _getGradeColor(item.grade),
                                                  _getGradeColor(item.grade).withOpacity(0.7),
                                                ],
                                              ),
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              '${item.grade.toStringAsFixed(1)}%',
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade200,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              'Weight: ${item.weight.toStringAsFixed(0)}%',
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade50,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
                                    onPressed: () => _removeItem(item),
                                  ),
                                ),
                              ],
                            ),
                          )),
                      const SizedBox(height: 24),
                      // Current Grade Display
                      Container(
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              _getGradeColor(_currentGrade),
                              _getGradeColor(_currentGrade).withOpacity(0.7),
                              Colors.purple.shade400,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: _getGradeColor(_currentGrade).withOpacity(0.6),
                              blurRadius: 30,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Row(
                                  children: [
                                    Icon(Icons.trending_up, color: Colors.white, size: 28),
                                    SizedBox(width: 12),
                                    Text(
                                      'Current Grade',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(16),
                                    border:
                                        Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                                  ),
                                  child: Text(
                                    'Total: ${_totalWeight.toStringAsFixed(0)}%',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  _currentGrade.toStringAsFixed(2),
                                  style: const TextStyle(
                                    fontSize: 72,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black26,
                                        offset: Offset(2, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.only(bottom: 16),
                                  child: Text(
                                    '%',
                                    style: TextStyle(
                                      fontSize: 36,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 28),
                                Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 16,
                                        offset: Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    _getLetterGrade(_currentGrade),
                                    style: TextStyle(
                                      fontSize: 56,
                                      fontWeight: FontWeight.bold,
                                      color: _getGradeColor(_currentGrade),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (_totalWeight != 100) ...[
                              const SizedBox(height: 20),
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(16),
                                  border:
                                      Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.warning_amber, color: Colors.white, size: 20),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Total weight is ${_totalWeight > 100 ? 'over' : 'under'} 100%',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ] else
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
                              child: Icon(Icons.calculate, size: 64, color: Colors.grey.shade400),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Add grade items to calculate',
                              style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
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
    _nameController.dispose();
    _gradeController.dispose();
    _weightController.dispose();
    super.dispose();
  }
}
