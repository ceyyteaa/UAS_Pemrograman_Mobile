import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final nameController = TextEditingController();
  DateTime? birthDate;
  String gender = '';
  String avatar = '';

  final avatars = {
    'female': ['👩‍🦰', '👩‍🦱', '🧕'],
    'male': ['👨‍🦱', '👨‍🦰'],
  };

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nameController.text = prefs.getString('name') ?? '';
      gender = prefs.getString('gender') ?? '';
      avatar = prefs.getString('avatar') ?? '';
      final date = prefs.getString('birthDate');
      if (date != null) birthDate = DateTime.parse(date);
    });
  }

  Future<void> _saveProfile() async {
    if (nameController.text.isEmpty ||
        gender.isEmpty ||
        avatar.isEmpty ||
        birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all profile data')),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', nameController.text);
    await prefs.setString('gender', gender);
    await prefs.setString('avatar', avatar);
    await prefs.setString('birthDate', birthDate!.toIso8601String());

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved successfully ✨')),
    );
  }

  Future<void> _pickBirthDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: birthDate ?? DateTime(2000),
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => birthDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Dashboard'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // ===== AVATAR =====
            Center(
              child: Text(
                avatar.isEmpty ? '🙂' : avatar,
                style: const TextStyle(fontSize: 80),
              ),
            ),
            const SizedBox(height: 12),

            // ===== NAME =====
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // ===== GENDER =====
            const Text(
              'Gender',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            RadioListTile(
              title: const Text('Female'),
              value: 'female',
              groupValue: gender,
              onChanged: (v) {
                setState(() {
                  gender = v!;
                  avatar = '';
                });
              },
            ),
            RadioListTile(
              title: const Text('Male'),
              value: 'male',
              groupValue: gender,
              onChanged: (v) {
                setState(() {
                  gender = v!;
                  avatar = '';
                });
              },
            ),

            const SizedBox(height: 12),

            // ===== AVATAR OPTIONS =====
            if (gender.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Choose Avatar',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: avatars[gender]!
                        .map(
                          (a) => GestureDetector(
                            onTap: () => setState(() => avatar = a),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: avatar == a
                                    ? Colors.amber.shade200
                                    : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                a,
                                style: const TextStyle(fontSize: 40),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),

            const SizedBox(height: 20),

            // ===== BIRTH DATE =====
            ListTile(
              title: const Text('Date of Birth'),
              subtitle: Text(
                birthDate == null
                    ? 'Select date'
                    : birthDate!.toLocal().toString().split(' ')[0],
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickBirthDate,
            ),

            const SizedBox(height: 24),

            // ===== SAVE BUTTON =====
            ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Save Profile',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
