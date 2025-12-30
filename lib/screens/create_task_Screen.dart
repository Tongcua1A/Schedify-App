import 'package:flutter/material.dart';

class CreateTaskScreen extends StatelessWidget {
  const CreateTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6E6FF),
      appBar: AppBar(
        title: const Text('Create Task'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ─── Task Input Box ─────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const TextField(
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Input new task here',
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ─── Bottom Options ─────────────────────
            Row(
              children: [
                // Category chip
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'No Category',
                    style: TextStyle(fontSize: 12),
                  ),
                ),

                const SizedBox(width: 12),

                // Date icon
                IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () {},
                ),

                // Checklist icon
                IconButton(
                  icon: const Icon(Icons.checklist),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
