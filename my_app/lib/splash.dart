// import 'package:flutter/material.dart';
// import 'package:my_app/const/constants.dart';

// class Splash extends StatefulWidget {
//   const Splash({super.key});

//   @override
//   State<Splash> createState() => _SplashState();
// }

// class _SplashState extends State<Splash> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: deeppurple ,
//       body: Column(
//        mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Center(
//             child: Container(
//               height: 200,
//               width: 470,
//               decoration: BoxDecoration(
//                 color: purple,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     SizedBox(height: 55,),
//                     Row(
//                       //  mainAxisAlignment: MainAxisAlignment.center,
//                        crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
                     
//                          Image(
//                           height: 60,
//                           width: 60,
//                           image: AssetImage("assets/stack-of-books.png")),
//                           SizedBox(
//                             width: 20,
//                           ),
//                           Text("Smart Student Assessment",
//                           style: TextStyle(
//                             color: pink,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 28
//                           ),),
//                            SizedBox(height: 30),
                    
                    
//                       ],
//                     ),
//                         /// --- LINEAR LOADER ---
//                        SizedBox(
//                           width: 200,
//                           child: LinearProgressIndicator(
//                             minHeight: 5,
//                             color: pink,
//                             backgroundColor: Colors.white24,
//                           ),
//                         ),
//                   ],
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:my_app/const/constants.dart';
import 'package:my_app/dashboard.dart';
import 'home.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Dashboard()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
              Color(0xFF4facfe),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Container(
            height: 220,
            width: 470,
            decoration: BoxDecoration(
              color:Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Image(
                        height: 60,
                        width: 60,
                        image: AssetImage("assets/stack-of-books.png"),
                      ),
                      const SizedBox(width: 20),
                      Flexible(
                        child: Text(
                          "Smart Student Assessment",
                          style: TextStyle(
                            color: biege,
                            fontWeight: FontWeight.bold,
                            fontSize: 26,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: 250,
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return LinearProgressIndicator(
                          value: _controller.value,
                          minHeight: 5,
                          color: biege,
                          backgroundColor: Colors.white24,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
