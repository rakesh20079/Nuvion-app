import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/neumorphic_style.dart';
import '../main.dart';
import '../widgets/settings_dialogs.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _mealReminders = true;
  bool _workoutReminders = true;
  bool _waterReminders = true;
  bool _weeklyReports = true;
  bool _metricSystem = true;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserDataProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFE0E5EC),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildProfileSummary(provider),
                  const SizedBox(height: 16),
                  _buildAccountSection(context, provider),
                  const SizedBox(height: 16),
                  _buildNotificationSection(),
                  const SizedBox(height: 16),
                  _buildGoalsSection(context, provider),
                  const SizedBox(height: 16),
                  _buildUnitsSection(context, provider),
                  const SizedBox(height: 16),
                  _buildAppearanceSection(),
                  const SizedBox(height: 16),
                  _buildPrivacySection(),
                  const SizedBox(height: 16),
                  _buildSignOutButton(context),
                  const SizedBox(height: 24),
                  _buildFooter(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: const Color(0xFF5A67D8),
      flexibleSpace: FlexibleSpaceBar(
        title: const Text('Settings', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        background: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF5A67D8),
          ),
        ),
      ),
      leading: IconButton(
        icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildProfileSummary(UserDataProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: const Color(0xFF5A67D8),
            child: Text(provider.name.isNotEmpty ? provider.name[0].toUpperCase() : 'U', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(provider.name.isNotEmpty ? provider.name : 'Your Name', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(provider.email.isNotEmpty ? provider.email : 'youremail@example.com', style: const TextStyle(color: Color(0xFF718096), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSection(BuildContext context, UserDataProvider provider) {
    return _buildSectionCard('Account', [
      _buildSettingRow(LucideIcons.user, 'Personal Information', 'Name, age, gender', const Color(0xFF5A67D8), onTap: () {
        showDialog(context: context, builder: (context) => const PersonalInfoDialog());
      }),
      _buildSettingRow(LucideIcons.mail, 'Email Address', 'Update your email', const Color(0xFF48BB78)),
      _buildSettingRow(LucideIcons.lock, 'Change Password', 'Update your password', const Color(0xFFA0AEC0)),
    ]);
  }

  Widget _buildNotificationSection() {
    return _buildSectionCard('Notifications', [
      SwitchListTile(
        title: const Text('Push Notifications', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        subtitle: const Text('Enable all notifications', style: TextStyle(fontSize: 12, color: Color(0xFF718096))),
        value: _pushNotifications,
        onChanged: (val) => setState(() => _pushNotifications = val),
        activeColor: const Color(0xFF48BB78),
        contentPadding: EdgeInsets.zero,
      ),
      const Divider(),
      _buildSwitchRow(LucideIcons.bellRing, 'Meal Reminders', 'Breakfast, lunch, dinner', _mealReminders, (val) => setState(() => _mealReminders = val)),
      _buildSwitchRow(LucideIcons.activity, 'Workout Reminders', 'Daily activity goals', _workoutReminders, (val) => setState(() => _workoutReminders = val)),
      _buildSwitchRow(LucideIcons.droplet, 'Water Reminders', 'Stay hydrated', _waterReminders, (val) => setState(() => _waterReminders = val)),
      _buildSwitchRow(LucideIcons.calendar, 'Weekly Reports', 'Progress summaries', _weeklyReports, (val) => setState(() => _weeklyReports = val)),
    ]);
  }

  Widget _buildGoalsSection(BuildContext context, UserDataProvider provider) {
    return _buildSectionCard('Goals & Targets', [
      _buildSettingRow(LucideIcons.heart, 'Daily Calorie Goal', 'Currently: 2000 kcal', const Color(0xFF5A67D8), onTap: () {
        showDialog(context: context, builder: (context) => const CalorieGoalDialog());
      }),
      _buildSettingRow(LucideIcons.activity, 'Macro Targets', 'Protein, carbs, fats', const Color(0xFF48BB78)),
      _buildSettingRow(LucideIcons.droplet, 'Water Intake Goal', 'Currently: ${provider.hydrationGoal} glasses', const Color(0xFF3B82F6), onTap: () {
        showDialog(context: context, builder: (context) => const WaterGoalDialog());
      }),
      _buildSettingRow(LucideIcons.scale, 'Weight Goal', 'Target: 68 kg', const Color(0xFFA0AEC0)),
    ]);
  }

  Widget _buildUnitsSection(BuildContext context, UserDataProvider provider) {
    return _buildSectionCard('Units & Preferences', [
      SwitchListTile(
        title: const Text('Metric System', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        subtitle: Text(_metricSystem ? 'kg, cm, ml' : 'lbs, in, oz', style: const TextStyle(fontSize: 12, color: Color(0xFF718096))),
        value: _metricSystem,
        onChanged: (val) => setState(() => _metricSystem = val),
        activeColor: const Color(0xFF48BB78),
        contentPadding: EdgeInsets.zero,
      ),
      const Divider(),
      _buildSettingRow(LucideIcons.languages, 'Language', provider.language, const Color(0xFF718096), onTap: () {
        showDialog(context: context, builder: (context) => const LanguageDialog());
      }),
      _buildSettingRow(LucideIcons.mapPin, 'Regional Preference', provider.region, const Color(0xFF718096), onTap: () {
        showDialog(context: context, builder: (context) => const RegionalPreferenceDialog());
      }),
    ]);
  }

  Widget _buildAppearanceSection() {
    return _buildSectionCard('Appearance', [
      Row(
        children: [
          Expanded(child: _buildAppearanceOption(LucideIcons.sun, 'Light', true)),
          const SizedBox(width: 12),
          Expanded(child: _buildAppearanceOption(LucideIcons.moon, 'Dark', false)),
        ],
      ),
    ]);
  }

  Widget _buildAppearanceOption(IconData icon, String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF5A67D8).withOpacity(0.1) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: active ? const Color(0xFF5A67D8) : Colors.transparent, width: 2),
      ),
      child: Column(
        children: [
          Icon(icon, color: active ? const Color(0xFF5A67D8) : const Color(0xFF718096)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: active ? const Color(0xFF5A67D8) : const Color(0xFF718096), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildPrivacySection() {
    return _buildSectionCard('Data & Privacy', [
      _buildSettingRow(LucideIcons.shield, 'Privacy Policy', 'Read our policy', const Color(0xFF5A67D8)),
      _buildSettingRow(LucideIcons.trash2, 'Delete Account', 'Permanently delete', const Color(0xFFE53E3E)),
    ]);
  }

  Widget _buildSectionCard(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSettingRow(IconData icon, String title, String subtitle, Color color, {VoidCallback? onTap}) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF718096))),
      trailing: const Icon(LucideIcons.chevronRight, size: 16, color: Color(0xFF718096)),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildSwitchRow(IconData icon, String title, String subtitle, bool value, Function(bool) onChanged) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF718096)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              Text(subtitle, style: const TextStyle(fontSize: 10, color: Color(0xFF718096))),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged, activeColor: const Color(0xFF48BB78)),
      ],
    );
  }

  Widget _buildSignOutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/signup'),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFE53E3E), width: 2),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: const Text('Sign Out', style: TextStyle(color: Color(0xFFE53E3E), fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildFooter() {
    return const Column(
      children: [
        Text('Nuvion v1.0.0', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
        SizedBox(height: 4),
        Text('Made with 💚 in India', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
      ],
    );
  }
}
