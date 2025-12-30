import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6E6FF), // light purple bg
      body: SafeArea(
        child: Column(
          children: [
            // ─── Top Bar ─────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.arrow_back_ios_new, size: 20),
                  Row(
                    children: const [
                      Icon(Icons.keyboard_arrow_down),
                      SizedBox(width: 12),
                      Icon(Icons.notifications_none),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ─── Calendar Card ───────────────────────
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    '22 Jan 2025',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Days row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _DayLabel('M'),
                      _DayLabel('T'),
                      _DayLabel('W'),
                      _DayLabel('T'),
                      _DayLabel('F'),
                      _DayLabel('S'),
                      _DayLabel('S'),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Dates grid (static for now — design first)
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: List.generate(31, (index) {
                      final day = index + 1;

                      final bool selected = day == 9;
                      final bool outlined = day == 18;

                      return Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected ? Colors.blue : Colors.transparent,
                          borderRadius: BorderRadius.circular(18),
                          border: outlined
                              ? Border.all(color: Colors.blue)
                              : null,
                        ),
                        child: Text(
                          '$day',
                          style: TextStyle(
                            color: selected
                                ? Colors.white
                                : day >= 22
                                    ? Colors.blue
                                    : Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // ─── Empty State Text ────────────────────
            const Text(
              'No task for the day',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 4),
            const Text(
              'Click "+" to create your tasks.',
              style: TextStyle(color: Colors.black45, fontSize: 12),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),

      // ─── Floating Action Button ─────────────────
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ─── Day Label Widget ───────────────────────────
class _DayLabel extends StatelessWidget {
  final String label;
  const _DayLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontWeight: FontWeight.w500,
        color: Colors.black54,
      ),
    );
  }
}
