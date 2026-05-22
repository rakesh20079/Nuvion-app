import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class PersonalInfoDialog extends StatefulWidget {
  const PersonalInfoDialog({super.key});

  @override
  State<PersonalInfoDialog> createState() => _PersonalInfoDialogState();
}

class _PersonalInfoDialogState extends State<PersonalInfoDialog> {
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  String _gender = 'male';

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<UserDataProvider>(context, listen: false);
    _nameController = TextEditingController(text: provider.name);
    _ageController = TextEditingController(text: provider.age);
    _gender = provider.gender.toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFE0E5EC),
      title: const Text('Personal Information', style: TextStyle(color: Color(0xFF1A202C))),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Update your personal details', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
            const SizedBox(height: 20),
            const Text('Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Enter your name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Age', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '5-120',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Gender', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _gender,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              items: const [
                DropdownMenuItem(value: 'male', child: Text('Male')),
                DropdownMenuItem(value: 'female', child: Text('Female')),
                DropdownMenuItem(value: 'other', child: Text('Other')),
                DropdownMenuItem(value: 'prefer-not-to-say', child: Text('Prefer not to say')),
              ],
              onChanged: (val) => setState(() => _gender = val!),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel', style: TextStyle(color: Color(0xFF718096)))),
        ElevatedButton(
          onPressed: () {
            final provider = Provider.of<UserDataProvider>(context, listen: false);
            provider.updateUserData(
              name: _nameController.text,
              age: _ageController.text,
              gender: _gender,
            );
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile updated successfully!'), backgroundColor: Color(0xFF48BB78)),
            );
          },
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A67D8), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: const Text('Save Changes', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class CalorieGoalDialog extends StatefulWidget {
  const CalorieGoalDialog({super.key});

  @override
  State<CalorieGoalDialog> createState() => _CalorieGoalDialogState();
}

class _CalorieGoalDialogState extends State<CalorieGoalDialog> {
  late TextEditingController _goalController;

  @override
  void initState() {
    super.initState();
    _goalController = TextEditingController(text: '2000');
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFE0E5EC),
      title: const Text('Daily Calorie Goal', style: TextStyle(color: Color(0xFF1A202C))),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Set your target daily calorie intake (800-5000 kcal)', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
          const SizedBox(height: 20),
          TextField(
            controller: _goalController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Calorie Goal (kcal)',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Recommended for your profile: 1800-2200 kcal', style: TextStyle(color: Color(0xFF718096), fontSize: 10)),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            // In a real app, update provider
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A67D8)),
          child: const Text('Update Goal', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class WaterGoalDialog extends StatefulWidget {
  const WaterGoalDialog({super.key});

  @override
  State<WaterGoalDialog> createState() => _WaterGoalDialogState();
}

class _WaterGoalDialogState extends State<WaterGoalDialog> {
  late TextEditingController _goalController;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<UserDataProvider>(context, listen: false);
    _goalController = TextEditingController(text: provider.hydrationGoal.toString());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFE0E5EC),
      title: const Text('Water Intake Goal', style: TextStyle(color: Color(0xFF1A202C))),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Set your daily water intake target (1-20 glasses)', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
          const SizedBox(height: 20),
          TextField(
            controller: _goalController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Daily Glasses',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 8),
          const Text('1 glass = ~250ml', style: TextStyle(color: Color(0xFF718096), fontSize: 10)),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            final provider = Provider.of<UserDataProvider>(context, listen: false);
            final val = int.tryParse(_goalController.text);
            if (val != null && val >= 1 && val <= 20) {
              provider.hydrationGoal = val;
            }
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF3B82F6)),
          child: const Text('Update Goal', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class LanguageDialog extends StatefulWidget {
  const LanguageDialog({super.key});

  @override
  State<LanguageDialog> createState() => _LanguageDialogState();
}

class _LanguageDialogState extends State<LanguageDialog> {
  String _selected = 'English';

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<UserDataProvider>(context, listen: false);
    _selected = provider.language;
  }

  @override
  Widget build(BuildContext context) {
    final languages = ['English', 'Hindi', 'Tamil', 'Telugu', 'Kannada', 'Malayalam', 'Bengali', 'Marathi'];
    return AlertDialog(
      backgroundColor: const Color(0xFFE0E5EC),
      title: const Text('Language'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: languages.length,
          itemBuilder: (context, index) {
            return RadioListTile<String>(
              title: Text(languages[index]),
              value: languages[index],
              groupValue: _selected,
              onChanged: (val) => setState(() => _selected = val!),
              activeColor: const Color(0xFF48BB78),
            );
          },
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            final provider = Provider.of<UserDataProvider>(context, listen: false);
            provider.language = _selected;
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF48BB78)),
          child: const Text('Save', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class RegionalPreferenceDialog extends StatefulWidget {
  const RegionalPreferenceDialog({super.key});

  @override
  State<RegionalPreferenceDialog> createState() => _RegionalPreferenceDialogState();
}

class _RegionalPreferenceDialogState extends State<RegionalPreferenceDialog> {
  String _selected = 'North Indian';

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<UserDataProvider>(context, listen: false);
    _selected = provider.region;
  }

  @override
  Widget build(BuildContext context) {
    final regions = ['North Indian', 'South Indian', 'East Indian', 'West Indian', 'Central Indian', 'Coastal'];
    return AlertDialog(
      backgroundColor: const Color(0xFFE0E5EC),
      title: const Text('Regional Preference'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: regions.length,
          itemBuilder: (context, index) {
            return RadioListTile<String>(
              title: Text(regions[index]),
              value: regions[index],
              groupValue: _selected,
              onChanged: (val) => setState(() => _selected = val!),
              activeColor: const Color(0xFF5A67D8),
            );
          },
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            final provider = Provider.of<UserDataProvider>(context, listen: false);
            provider.region = _selected;
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A67D8)),
          child: const Text('Save', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
