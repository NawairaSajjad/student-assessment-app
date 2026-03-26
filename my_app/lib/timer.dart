import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class StudyTimer extends StatefulWidget {
  const StudyTimer({Key? key}) : super(key: key);

  @override
  State<StudyTimer> createState() => _StudyTimerState();
}

class _StudyTimerState extends State<StudyTimer> with TickerProviderStateMixin {
  int _minutes = 25;
  int _seconds = 0;
  bool _isActive = false;
  bool _isBreak = false;
  int _sessionsCompleted = 0;
  Timer? _timer;
  late AnimationController _pulseController;
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _rotationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
  }

  void _startTimer() {
    setState(() => _isActive = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds == 0) {
          if (_minutes == 0) {
            _isActive = false;
            if (!_isBreak) _sessionsCompleted++;
            _handleTimerComplete();
            timer.cancel();
          } else {
            _minutes--;
            _seconds = 59;
          }
        } else {
          _seconds--;
        }
      });
    });
  }

  void _handleTimerComplete() {
    if (_isBreak) {
      _isBreak = false;
      _minutes = 25;
      _seconds = 0;
    } else {
      _isBreak = true;
      _minutes = 5;
      _seconds = 0;
    }
  }

  void _pauseTimer() {
    setState(() => _isActive = false);
    _timer?.cancel();
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isActive = false;
      _minutes = _isBreak ? 5 : 25;
      _seconds = 0;
    });
  }

  void _startBreak() {
    _timer?.cancel();
    setState(() {
      _isActive = false;
      _isBreak = true;
      _minutes = 5;
      _seconds = 0;
    });
  }

  double get _progress {
    final totalSeconds = _isBreak ? 300 : 1500;
    final currentSeconds = _minutes * 60 + _seconds;
    return 1 - (currentSeconds / totalSeconds);
  }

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

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Colors.orange.shade50.withOpacity(0.5),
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
                    Color(0xFFf093fb),
                    Color(0xFFf5576c),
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
                      border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                    ),
                    child: const Icon(Icons.timer, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Study Timer',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Pomodoro Technique',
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
      
            // Timer Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Mode Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _isBreak
                              ? [const Color(0xFF56ab2f), const Color(0xFFa8e063)]
                              : [const Color(0xFF4facfe), const Color(0xFF00f2fe)],
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: (_isBreak ? const Color(0xFF56ab2f) : const Color(0xFF4facfe))
                                .withOpacity(0.5),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _isBreak ? '☕' : '📚',
                            style: const TextStyle(fontSize: 20),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _isBreak ? 'Break Time' : 'Study Session',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
      
                    const SizedBox(height: 40),
      
                    // Circular Timer with animated background
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // Animated rotating gradient background
                        AnimatedBuilder(
                          animation: _rotationController,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: _rotationController.value * 2 * math.pi,
                              child: Container(
                                width: 280,
                                height: 280,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: SweepGradient(
                                    colors: _isBreak
                                        ? [
                                            const Color(0xFF56ab2f),
                                            const Color(0xFFa8e063),
                                            const Color(0xFF56ab2f),
                                          ]
                                        : [
                                            const Color(0xFFf093fb),
                                            const Color(0xFFf5576c),
                                            const Color(0xFFffd700),
                                            const Color(0xFFf093fb),
                                          ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        // White circle
                        Container(
                          width: 260,
                          height: 260,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        // Progress indicator
                        SizedBox(
                          width: 240,
                          height: 240,
                          child: CircularProgressIndicator(
                            value: _progress,
                            strokeWidth: 16,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _isBreak ? const Color(0xFF56ab2f) : const Color(0xFFf5576c),
                            ),
                            strokeCap: StrokeCap.round,
                          ),
                        ),
                        // Pulsing effect when active
                        if (_isActive)
                          AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              return Container(
                                width: 200 + (_pulseController.value * 20),
                                height: 200 + (_pulseController.value * 20),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      (_isBreak ? const Color(0xFF56ab2f) : const Color(0xFFf5576c))
                                          .withOpacity(0.1 * (1 - _pulseController.value)),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        // Time display
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                colors: _isBreak
                                    ? [const Color(0xFF56ab2f), const Color(0xFFa8e063)]
                                    : [const Color(0xFFf093fb), const Color(0xFFf5576c)],
                              ).createShader(bounds),
                              child: Text(
                                '${_minutes.toString().padLeft(2, '0')}:${_seconds.toString().padLeft(2, '0')}',
                                style: const TextStyle(
                                  fontSize: 72,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontFeatures: [FontFeature.tabularFigures()],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
      
                    const SizedBox(height: 40),
      
                    // Control Buttons
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: _isActive
                                  ? [const Color(0xFFff6b6b), const Color(0xFFffa502)]
                                  : [const Color(0xFF56ab2f), const Color(0xFFa8e063)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: (_isActive ? const Color(0xFFff6b6b) : const Color(0xFF56ab2f))
                                    .withOpacity(0.5),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton.icon(
                            onPressed: _isActive ? _pauseTimer : _startTimer,
                            icon: Icon(_isActive ? Icons.pause : Icons.play_arrow, size: 24),
                            label: Text(
                              _isActive ? 'Pause' : 'Start',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFf093fb), width: 2),
                          ),
                          child: ElevatedButton.icon(
                            onPressed: _resetTimer,
                            icon: const Icon(Icons.refresh, size: 24),
                            label: const Text('Reset', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: const Color(0xFFf093fb),
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                            ),
                          ),
                        ),
                        if (!_isBreak)
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: const Color(0xFF56ab2f), width: 2),
                            ),
                            child: ElevatedButton.icon(
                              onPressed: _startBreak,
                              icon: const Icon(Icons.coffee, size: 24),
                              label: const Text('Break', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                foregroundColor: const Color(0xFF56ab2f),
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                              ),
                            ),
                          ),
                      ],
                    ),
      
                    const SizedBox(height: 32),
      
                    // Sessions Completed
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF667eea),
                            Color(0xFF764ba2),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF667eea).withOpacity(0.5),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.emoji_events, color: Colors.amber, size: 28),
                              SizedBox(width: 12),
                              Text(
                                'Sessions Completed Today',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '$_sessionsCompleted',
                            style: const TextStyle(
                              fontSize: 64,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
      
                    const SizedBox(height: 20),
      
                    // Tips
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFffeaa7).withOpacity(0.3),
                            const Color(0xFFfdcb6e).withOpacity(0.3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFfdcb6e).withOpacity(0.5), width: 2),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFfdcb6e),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.lightbulb, color: Colors.white, size: 20),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Pomodoro Tips',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Color(0xFFd63031),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            '⏰ 25 minutes focused work\n☕ 5 minute breaks\n🎯 After 4 sessions, take 15-30 min break\n✨ Stay focused, avoid distractions!',
                            style: TextStyle(
                              color: Color(0xFF2d3436),
                              fontSize: 14,
                              height: 1.6,
                            ),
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
    _timer?.cancel();
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }
}
