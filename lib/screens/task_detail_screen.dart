import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';


class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6DFFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// CATEGORY
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('Work'),
                    SizedBox(width: 4),
                    Icon(Icons.keyboard_arrow_down, size: 18),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// TITLE
              const Text(
                'Infoe 1',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              /// ADD SUBTASK
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Sub-task'),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blue,
                ),
              ),

              const Divider(height: 32),

              /// OPTIONS LIST
              _optionRow(
                icon: Icons.calendar_today,
                label: 'Due Date',
                value: '2025/12/25',
              ),

              _optionRow(
                icon: Icons.access_time,
                label: 'Time & Reminder',
                value: 'No',
              ),

              _optionRow(
                icon: Icons.repeat,
                label: 'Repeat Task',
                value: 'No',
              ),

              _optionRow(
                icon: Icons.notes,
                label: 'Notes',
                value: 'ADD',
              ),

              _optionRow(
                icon: Icons.attach_file,
                label: 'Attachment',
                value: 'ADD',
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Reusable row
  Widget _optionRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade700, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
