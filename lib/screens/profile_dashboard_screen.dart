import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class ProfileDashboardScreen extends StatefulWidget {
  const ProfileDashboardScreen({super.key});

  @override
  State<ProfileDashboardScreen> createState() =>
      _ProfileDashboardScreenState();
}

class _ProfileDashboardScreenState
    extends State<ProfileDashboardScreen> {
  String name = 'No Name';
  String gender = '';
  String avatar = '😊';

  final List<String> avatars = ['😊', '😎', '👩‍🦱', '👩‍🧕', '👨‍🦱', '👨‍🦰'];

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('profile_name') ?? 'No Name';
      gender = prefs.getString('profile_gender') ?? '';
      avatar = prefs.getString('profile_avatar') ?? '😊';
    });
  }

  Future<void> _saveProfile(
      String newName, String newGender, String newAvatar) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_name', newName);
    await prefs.setString('profile_gender', newGender);
    await prefs.setString('profile_avatar', newAvatar);
    _loadProfile();
  }

  void _showEditProfile() {
    final nameController = TextEditingController(text: name);
    String selectedGender = gender;
    String selectedAvatar = avatar;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: StatefulBuilder(
          builder: (context, setModalState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.amber : Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 16),

                TextField(
                  controller: nameController,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  value:
                      selectedGender.isEmpty ? null : selectedGender,
                  dropdownColor:
                      isDark ? const Color(0xFF2B235A) : Colors.white,
                  items: const [
                    DropdownMenuItem(
                        value: 'Female', child: Text('Female')),
                    DropdownMenuItem(
                        value: 'Male', child: Text('Male')),
                  ],
                  onChanged: (v) =>
                      setModalState(() => selectedGender = v ?? ''),
                  decoration: const InputDecoration(
                    labelText: 'Gender',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                Wrap(
                  spacing: 10,
                  children: avatars
                      .map(
                        (e) => GestureDetector(
                          onTap: () =>
                              setModalState(() => selectedAvatar = e),
                          child: CircleAvatar(
                            radius: 24,
                            backgroundColor: selectedAvatar == e
                                ? Colors.amber
                                : Colors.grey.shade300,
                            child: Text(e,
                                style: const TextStyle(fontSize: 22)),
                          ),
                        ),
                      )
                      .toList(),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    _saveProfile(
                      nameController.text.trim(),
                      selectedGender,
                      selectedAvatar,
                    );
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),

                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 52,
                backgroundColor: Colors.deepPurpleAccent,
                child: Text(avatar,
                    style: const TextStyle(fontSize: 40)),
              ),
              const SizedBox(height: 12),

              Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),

              const SizedBox(height: 20),

              OutlinedButton.icon(
                icon: Icon(
                  Icons.edit,
                  color: isDark ? Colors.amber : Colors.deepPurple,
                ),
                label: Text(
                  'Edit Profile',
                  style: TextStyle(
                    color:
                        isDark ? Colors.amber : Colors.deepPurple,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color:
                        isDark ? Colors.amber : Colors.deepPurple,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: _showEditProfile,
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: _logout,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
