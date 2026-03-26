// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:http/http.dart' as http;
// import 'dart:io';
// import 'package:http_parser/http_parser.dart';

// Future<void> uploadPdf() async {
//   final result = await FilePicker.platform.pickFiles(
//     type: FileType.custom,
//     allowedExtensions: ['pdf'],
//     withData: true, // <-- important for web
//   );

//   if (result == null) return;

//   var fileBytes = result.files.single.bytes!;
//   var fileName = result.files.single.name;

//   var request = http.MultipartRequest(
//     'POST',
//     Uri.parse('http://192.168.0.107:8000/upload'),
//   );

//   request.files.add(
//     http.MultipartFile.fromBytes(
//       'file',
//       fileBytes,
//       filename: fileName,
//       contentType: MediaType("application", "pdf"),
//     ),
//   );

//   var response = await request.send();
//   var respStr = await response.stream.bytesToString();

//   print("Backend Response: $respStr");
// }

// Future<String> askQuestion(String question) async {
//   final url = Uri.parse("http://192.168.0.107:8000/ask");

//   final response = await http.post(
//     url,
//     headers: {"Content-Type": "application/json"},
//     body: '{"question": "$question"}',
//   );

//   if (response.statusCode == 200) {
//     return response.body;
//   } else {
//     return "Error: ${response.statusCode}";
//   }
// }


// // Future<void> uploadPdf() async {
// //   final result = await FilePicker.platform.pickFiles(
// //     type: FileType.custom,
// //     allowedExtensions: ['pdf'],
// //   );

// //   if (result == null) return;

// //   File file = File(result.files.single.path!);

// //   var request = http.MultipartRequest(
// //     'POST',
// //     Uri.parse('http://192.168.10.5:8000/upload-file'), // CHANGE HERE
// //   );

// //   request.files.add(
// //     await http.MultipartFile.fromPath(
// //       'file',
// //       file.path,
// //       contentType: MediaType('application', 'pdf'),
// //     ),
// //   );

// //   var response = await request.send();
// //   print(await response.stream.bytesToString());
// // }


// class Home extends StatefulWidget {
//   const Home({super.key});

//   @override
//   State<Home> createState() => _HomeState();
// }

// class _HomeState extends State<Home> {
//   final TextEditingController _controller = TextEditingController();
//   List<String> messages = []; // chat messages

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF5D3587),

//       appBar: AppBar(
//         backgroundColor: const Color(0xFF392467),
//         centerTitle: true,
//         elevation: 6,
//         shadowColor: Colors.black54,
//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: const Icon(Icons.arrow_back, color: Color(0xFFFFD1E3)),
//         ),
//         title: const Text(
//           "Smart Student Assistance",
//           style: TextStyle(fontSize: 26, 
//           fontWeight: FontWeight.bold,
//           color: Color(0xFFFFD1E3)),
//         ),
//       ),

//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//         child: Center(
//           child: Container(
//             height: 500,
//             width: 750,
//             padding: const EdgeInsets.all(18),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(22),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.2),
//                   blurRadius: 12,
//                   spreadRadius: 1,
//                   offset: const Offset(2, 4),
//                 )
//               ],
//             ),

//             child: Column(
//               children: [
//                 // Header
//                 Container(
//                   height: 65,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFE82972),
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "Ask Your Doubts Here",
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                         letterSpacing: 0.8,
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 15),

//                 // CHAT AREA
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade100,
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: ListView.builder(
//                       itemCount: messages.length,
//                       reverse: true,
//                       itemBuilder: (context, index) {
//                         return Align(
//                           alignment: Alignment.centerLeft,
//                           child: Container(
//                             margin: const EdgeInsets.only(bottom: 10),
//                             padding: const EdgeInsets.all(14),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFFFEBF3),
//                               borderRadius: BorderRadius.circular(14),
//                               border: Border.all(
//                                 color: const Color(0xFFE82972),
//                                 width: 1,
//                               ),
//                             ),
//                             child: Text(
//                               messages[messages.length - 1 - index],
//                               style: const TextStyle(fontSize: 16),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 10),

//                 // INPUT + SEND + UPLOAD PDF
//                 Row(
//                   children: [
//                     // UPLOAD FILE BUTTON
//                     IconButton(
//                       onPressed: () async {
//                         await uploadPdf();
//                         setState(() {
//                           messages.add("📄 PDF Uploaded Successfully!");
//                         });
//                       },
//                       icon: Icon(Icons.upload_file,
//                           size: 30, color: Colors.purple.shade800),
//                       tooltip: "Upload PDF",
//                     ),

//                     const SizedBox(width: 10),

//                     // Text Field
//                     Expanded(
//                       child: TextField(
//                         controller: _controller,
//                         decoration: InputDecoration(
//                           hintText: "Type your question...",
//                           filled: true,
//                           fillColor: Colors.grey.shade200,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 14,
//                             vertical: 14,
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(16),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(width: 10),

//                     // Send Button
//                     Container(
//                       height: 50,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFFE82972),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 22,
//                             vertical: 14,
//                           ),
//                         ),
//                       onPressed: () async {
//   if (_controller.text.trim().isEmpty) return;

//   String question = _controller.text.trim();
//   setState(() {
//     messages.add("🧑‍🎓 You: $question");
//   });
//   _controller.clear();

//   // CALL BACKEND
//   String reply = await askQuestion(question);

//   setState(() {
//     messages.add("🤖 Bot: $reply");
//   });
// },

//                         child: const Text(
//                           "Send",
//                           style: TextStyle(fontSize: 16, color: Colors.white),
//                         ),
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:http_parser/http_parser.dart';

// THEME COLORS
const Color appBarColor = Color(0xFF392467); // Dark Purple
const Color bgColor = Color(0xFF5D3587); // Purple
const Color accentPink = Color(0xFFE82972); // Hot Pink
const Color lightPink = Color(0xFFFFD1E3); // Light Pink

Future<void> uploadPdf() async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['pdf'],
    withData: true,
  );

  if (result == null) return;

  var fileBytes = result.files.single.bytes!;
  var fileName = result.files.single.name;

  var request = http.MultipartRequest(
    'POST',
    Uri.parse('http://192.168.0.102:8000/upload'),
  );

  request.files.add(
    http.MultipartFile.fromBytes(
      'file',
      fileBytes,
      filename: fileName,
      contentType: MediaType("application", "pdf"),
    ),
  );

  var response = await request.send();
  print(await response.stream.bytesToString());
}

Future<String> askQuestion(String question) async {
  final url = Uri.parse("http://192.168.0.102:8000/ask");

  final response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: '{"question": "$question"}',
  );

  return response.statusCode == 200 ? response.body : "Error: ${response.statusCode}";
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, String>> messages = []; // { "sender": "user/bot", "msg": "" }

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
         decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
              Color(0xFF4facfe),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Center(
            child: Container(
              height: 500,
              width: 750,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(2, 4),
                  )
                ],
              ),
        
              child: Column(
                children: [
                  // HEADER
                  Container(
                    height: 65,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color:     Color(0xFF4facfe).withOpacity(0.6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Text(
                        "Ask Your Doubts Here",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 15),
        
                  // CHAT AREA
                  Expanded(
                    child: ListView.builder(
                      reverse: true,
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[messages.length - 1 - index];
                        bool isUser = msg["sender"] == "user";
        
                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isUser ? accentPink : Color(0xFFFFEBF3),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: accentPink,
                                width: 1,
                              ),
                            ),
                            child: Text(
                              msg["msg"]!,
                              style: TextStyle(
                                fontSize: 16,
                                color: isUser ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
        
                  const SizedBox(height: 10),
        
                  // INPUT + SEND + UPLOAD
                  Row(
                    children: [
                      IconButton(
                        onPressed: () async {
                          await uploadPdf();
                          setState(() {
                            messages.add({
                              "sender": "bot",
                              "msg": "📄 PDF Uploaded Successfully!"
                            });
                          });
                        },
                        icon: Icon(Icons.upload_file,
                            size: 30, color: appBarColor),
                      ),
        
                      const SizedBox(width: 10),
        
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: "Type your question...",
                            filled: true,
                            fillColor: Colors.grey.shade200,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                          ),
                        ),
                      ),
        
                      const SizedBox(width: 10),
        
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF764ba2).withOpacity(0.7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 14,
                          ),
                        ),
                        onPressed: () async {
                          if (_controller.text.trim().isEmpty) return;
        
                          String question = _controller.text.trim();
                          _controller.clear();
        
                          setState(() {
                            messages.add({
                              "sender": "user",
                              "msg": " $question",
                            });
                          });
        
                          String reply = await askQuestion(question);
        
                          setState(() {
                            messages.add({
                              "sender": "bot",
                              "msg": " $reply",
                            });
                          });
                        },
                        child: const Text(
                          "Send",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

