import 'package:flutter/material.dart';

void main() {
  runApp(const StudyPlannerApp());
}

class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MY STUDY PLANNER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const StudyPlannerHomePage(),
    );
  }
}

class StudyPlannerHomePage extends StatefulWidget {
  const StudyPlannerHomePage({super.key});

  @override
  State<StudyPlannerHomePage> createState() => _StudyPlannerHomePageState();
}

class _StudyPlannerHomePageState extends State<StudyPlannerHomePage> {
  List<Map<String, dynamic>> goals = [
    {'subject': 'IKINYARWANDA', 'hours': 3.0, 'done': false},
    {'subject': 'AMATEKA YINKOTANYI', 'hours': 2.5, 'done': false},
    {'subject': 'GENERAL PAPER', 'hours': 2.0, 'done': false},
  ];

  void addGoal() {
    final courseController = TextEditingController();
    final hoursController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Adding a New Study Goal'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: courseController,
                decoration: const InputDecoration(
                  labelText: 'Course Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: hoursController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'STUDY HOURS',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                courseController.dispose();
                hoursController.dispose();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                String course = courseController.text.trim();
                double? hours = double.tryParse(hoursController.text);

                if (course.isNotEmpty && hours != null && hours > 0) {
                  setState(() {
                    goals.add({
                      'subject': course,
                      'hours': hours,
                      'done': false,
                    });
                  });

                  Navigator.pop(context);
                  courseController.dispose();
                  hoursController.dispose();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void changeStatus(int index) {
    setState(() {
      goals[index]['done'] = !goals[index]['done'];
    });
  }

  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    int completed = goals.where((goal) => goal['done'] == true).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MY STUDY PLANNER'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'STUDY GOALS',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              'Completed: $completed / ${goals.length}',
              style: const TextStyle(color: Colors.green, fontSize: 16),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: goals.isEmpty
                  ? const Center(
                      child: Text('No study goals. Press + to add one.'),
                    )
                  : ListView.builder(
                      itemCount: goals.length,
                      itemBuilder: (context, index) {
                        String subject = goals[index]['subject'];
                        double hours = goals[index]['hours'];
                        bool done = goals[index]['done'];

                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: done,
                              activeColor: Colors.green,
                              onChanged: (value) {
                                changeStatus(index);
                              },
                            ),
                            onTap: () {
                              changeStatus(index);
                            },
                            title: Text(
                              subject,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: done ? Colors.grey : Colors.green,
                                decoration: done
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            subtitle: Text(
                              '$hours hours',
                              style: TextStyle(
                                decoration: done
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                deleteGoal(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addGoal,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
