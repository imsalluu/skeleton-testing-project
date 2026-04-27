import 'package:flutter/material.dart';
import 'package:flutter_skeleton_plus/flutter_skeleton_plus.dart';

void main() {
  runApp(const DailyRoutineApp());
}

class DailyRoutineApp extends StatelessWidget {
  const DailyRoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Routine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F12),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurpleAccent,
          brightness: Brightness.dark,
          primary: Colors.deepPurpleAccent,
          surface: const Color(0xFF1E1E24),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E1E24),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: Colors.white.withOpacity(0.05),
              width: 1,
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          titleLarge: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      home: const RoutineHomeScreen(),
    );
  }
}

class Routine {
  String id;
  String title;
  String time;
  bool isCompleted;

  Routine({
    required this.id,
    required this.title,
    required this.time,
    this.isCompleted = false,
  });
}

class RoutineHomeScreen extends StatefulWidget {
  const RoutineHomeScreen({super.key});

  @override
  State<RoutineHomeScreen> createState() => _RoutineHomeScreenState();
}

class _RoutineHomeScreenState extends State<RoutineHomeScreen> {
  bool _isLoading = true;
  final List<Routine> _routines = [
    Routine(id: '1', title: 'Wake up & Hydrate', time: '06:00 AM', isCompleted: true),
    Routine(id: '2', title: 'Morning Exercise', time: '06:30 AM'),
    Routine(id: '3', title: 'Healthy Breakfast', time: '07:30 AM'),
    Routine(id: '4', title: 'Start Deep Work', time: '09:00 AM'),
    Routine(id: '5', title: 'Lunch Break', time: '01:00 PM'),
    Routine(id: '6', title: 'Evening Walk', time: '05:30 PM'),
    Routine(id: '7', title: 'Read a Book', time: '09:00 PM'),
  ];

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  Future<void> _simulateLoading() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _addRoutine(String title, String time) {
    setState(() {
      _routines.add(
        Routine(
          id: DateTime.now().toString(),
          title: title,
          time: time,
        ),
      );
    });
  }

  void _toggleRoutine(String id) {
    setState(() {
      final index = _routines.indexWhere((r) => r.id == id);
      if (index != -1) {
        _routines[index].isCompleted = !_routines[index].isCompleted;
      }
    });
  }

  void _showAddRoutineSheet() {
    String newTitle = '';
    String newTime = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          left: 24,
          right: 24,
          top: 24,
        ),
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E24),
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add New Routine',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              decoration: InputDecoration(
                hintText: 'Routine Title',
                filled: true,
                fillColor: Colors.black.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => newTitle = value,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Time (e.g. 08:00 AM)',
                filled: true,
                fillColor: Colors.black.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => newTime = value,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  if (newTitle.isNotEmpty && newTime.isNotEmpty) {
                    _addRoutine(newTitle, newTime);
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Add Routine', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            backgroundColor: Colors.transparent,
            title: const Text('Daily Routine'),
            centerTitle: false,
            actions: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                    _simulateLoading();
                  });
                },
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: _isLoading
                ? SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Skeleton(
                          isLoading: true,
                          skeleton: SkeletonListTile(
                            hasSubtitle: true,
                            leadingStyle: SkeletonAvatarStyle(),
                          ),
                          child: SizedBox.shrink(),
                        ),
                      ),
                      childCount: 5,
                    ),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final routine = _routines[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () => _toggleRoutine(routine.id),
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: routine.isCompleted
                                            ? Colors.deepPurpleAccent.withOpacity(0.2)
                                            : Colors.white.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        routine.isCompleted ? Icons.check_circle : Icons.circle_outlined,
                                        color: routine.isCompleted ? Colors.deepPurpleAccent : Colors.white38,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            routine.title,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              decoration: routine.isCompleted ? TextDecoration.lineThrough : null,
                                              color: routine.isCompleted ? Colors.white38 : Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            routine.time,
                                            style: TextStyle(
                                              color: routine.isCompleted ? Colors.white24 : Colors.white60,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: _routines.length,
                    ),
                  ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddRoutineSheet,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
