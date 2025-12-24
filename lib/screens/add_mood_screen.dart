import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/mood_provider.dart';
import '../models/mood.dart';

class AddMoodScreen extends StatefulWidget {
  final int? editIndex;
  const AddMoodScreen({super.key, this.editIndex});

  @override
  State<AddMoodScreen> createState() => _AddMoodScreenState();
}

class _AddMoodScreenState extends State<AddMoodScreen> {
  String selectedMood = '';
  final TextEditingController noteController = TextEditingController();

  final List<String> moods = [
    'Happy 😊',
    'Sad 😔',
    'Tired 😴',
    'Angry 😡',
    'Chill 😌',
    'Excited 🤩',
    'Anxious 😰',
    'Motivated 🔥',
    'Relaxed 🧘',
    'Loved 💖',
  ];

  @override
  void initState() {
    super.initState();

    if (widget.editIndex != null) {
      final provider = context.read<MoodProvider>();
      final mood = provider.moods[widget.editIndex!];
      selectedMood = mood.mood;
      noteController.text = mood.note ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editIndex != null;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Mood' : 'Add Mood'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ================= MOOD LIST =================
            Container(
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF2B235A)
                    : const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12,
                  ),
                ],
              ),
              child: Column(
                children: moods.map((m) {
                  return RadioListTile<String>(
                    title: Text(
                      m,
                      style: TextStyle(
                        color: isDark
                            ? const Color(0xFFFFF1A8)
                            : const Color(0xFF3A2E6E),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    value: m,
                    groupValue: selectedMood,
                    activeColor: const Color(0xFFB197FC),
                    onChanged: (value) {
                      setState(() => selectedMood = value!);
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // ================= MOOD NOTE =================
            TextField(
              controller: noteController,
              maxLines: 3,
              style: TextStyle(
                color: isDark
                    ? Colors.white
                    : const Color(0xFF3A2E6E),
              ),
              decoration: InputDecoration(
                hintText: 'Mood note (optional)',
                hintStyle: TextStyle(
                  color: isDark
                      ? Colors.white54
                      : Colors.grey.shade600,
                ),
                filled: true,
                fillColor: isDark
                    ? const Color(0xFF2B235A)
                    : Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ================= SAVE BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB197FC),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 4,
                ),
                onPressed: selectedMood.isEmpty
                    ? null
                    : () async {
                        final provider =
                            context.read<MoodProvider>();

                        final mood = Mood(
                          mood: selectedMood,
                          date: DateTime.now(),
                          note: noteController.text,
                        );

                        if (isEdit) {
                          final confirm =
                              await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('Update Mood'),
                              content: const Text(
                                  'Save changes to this mood?'),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, true),
                                  child: const Text('Update'),
                                ),
                              ],
                            ),
                          );

                          if (confirm == true) {
                            provider.updateMood(
                                widget.editIndex!, mood);
                            Navigator.pop(context);
                          }
                        } else {
                          provider.addMood(mood);
                          Navigator.pop(context);
                        }
                      },
                child: Text(
                  isEdit ? 'Update Mood' : 'Save Mood',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
