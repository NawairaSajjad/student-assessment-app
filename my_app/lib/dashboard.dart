import 'package:flutter/material.dart';
import 'package:my_app/home.dart';
import 'package:my_app/timer.dart';
import 'package:my_app/grade.dart';
import 'package:my_app/task.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF764ba2), // matches your gradient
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

      drawer: Drawer(
        child: Theme(
          data: Theme.of(context).copyWith(
            iconTheme: const IconThemeData(color: Color(0xFF764ba2)), // purple from gradient
            textTheme: const TextTheme(
              bodyMedium: TextStyle(
                color: Colors.black87,
                fontSize: 16,
              ),
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF667eea),
                      Color(0xFF764ba2),
                      Color(0xFFf093fb),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Text(
                  'Dashboard Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.smart_toy_rounded),
                title: const Text('AI Bot'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Home()),
                  );
                },
              ),

              ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text('Assignment Tracker'),
                onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const TaskManager()),);},
              ),

              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Timer'),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const StudyTimer()),);
                },
              ),
                ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Grade calculator'),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const GradeCalculator()),);
                },
              ),
            ],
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
      ),
    );
  }
}
