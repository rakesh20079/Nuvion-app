import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../main.dart';
import '../utils/neumorphic_style.dart';

class SetupWizard extends StatefulWidget {
  const SetupWizard({super.key});

  @override
  State<SetupWizard> createState() => _SetupWizardState();
}

class _SetupWizardState extends State<SetupWizard> {
  int _step = 1;
  final int _totalSteps = 3;

  void _handleNext() {
    if (_step < _totalSteps) {
      setState(() {
        _step++;
      });
    } else {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  void _handleBack() {
    if (_step > 1) {
      setState(() {
        _step--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final userDataProvider = Provider.of<UserDataProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFE0E5EC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Progress Bar
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Step $_step of $_totalSteps',
                        style: const TextStyle(color: Color(0xFF718096), fontSize: 12),
                      ),
                      Text(
                        '${((_step / _totalSteps) * 100).round()}%',
                        style: const TextStyle(
                          color: Color(0xFF5A67D8),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 8,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: _step / _totalSteps,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF5A67D8),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              Expanded(
                child: SingleChildScrollView(
                  child: _buildStepContent(userDataProvider),
                ),
              ),

              const SizedBox(height: 24),

              // Navigation
              Row(
                children: [
                  if (_step > 1)
                    Expanded(
                      flex: 1,
                      child: OutlinedButton.icon(
                        onPressed: _handleBack,
                        icon: const Icon(LucideIcons.chevronLeft, size: 18),
                        label: const Text('Back'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF5A67D8),
                          side: const BorderSide(color: Color(0xFF5A67D8)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  if (_step > 1) const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _handleNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5A67D8),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(_step == _totalSteps ? 'Complete Setup' : 'Continue'),
                          const SizedBox(width: 8),
                          const Icon(LucideIcons.chevronRight, size: 18),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(UserDataProvider provider) {
    switch (_step) {
      case 1:
        return _buildStep1(provider);
      case 2:
        return _buildStep2(provider);
      case 3:
        return _buildStep3(provider);
      default:
        return Container();
    }
  }

  Widget _buildStep1(UserDataProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Personal Information',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A202C),
          ),
        ),
        const SizedBox(height: 24),
        _buildLabel('Full Name'),
        _buildTextField(
          initialValue: provider.name,
          hintText: 'Enter your name',
          onChanged: (val) => provider.updateUserData(name: val),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Age'),
                  _buildTextField(
                    initialValue: provider.age,
                    hintText: '25',
                    keyboardType: TextInputType.number,
                    onChanged: (val) => provider.updateUserData(age: val),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Gender'),
                  _buildDropdown(
                    value: provider.gender.isEmpty ? null : provider.gender,
                    items: ['male', 'female', 'other'],
                    onChanged: (val) => provider.updateUserData(gender: val),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Height (cm)'),
                  _buildTextField(
                    initialValue: provider.height,
                    hintText: '170',
                    keyboardType: TextInputType.number,
                    onChanged: (val) => provider.updateUserData(height: val),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Weight (kg)'),
                  _buildTextField(
                    initialValue: provider.weight,
                    hintText: '70',
                    keyboardType: TextInputType.number,
                    onChanged: (val) => provider.updateUserData(weight: val),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep2(UserDataProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Health Goals',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A202C),
          ),
        ),
        const SizedBox(height: 24),
        _buildLabel('Fitness Goal'),
        _buildSegmentedControl(
          options: ['Lose', 'Maintain', 'Gain'],
          selected: provider.goal,
          onSelected: (val) => provider.updateUserData(goal: val),
          color: const Color(0xFF5A67D8),
        ),
        const SizedBox(height: 24),
        _buildLabel('Diet Type'),
        _buildSegmentedControl(
          options: ['Veg', 'Non-Veg', 'Jain'],
          selected: provider.dietType,
          onSelected: (val) => provider.updateUserData(dietType: val),
          color: const Color(0xFF48BB78),
        ),
        const SizedBox(height: 24),
        _buildLabel('Regional Preference'),
        _buildDropdown(
          value: provider.region.isEmpty ? null : provider.region,
          items: ['north', 'south', 'east', 'west', 'central'],
          onChanged: (val) => provider.updateUserData(region: val),
        ),
      ],
    );
  }

  Widget _buildStep3(UserDataProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Preferences',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A202C),
          ),
        ),
        const SizedBox(height: 24),
        _buildLabel('Language'),
        _buildDropdown(
          value: provider.language,
          items: ['English', 'Hindi', 'Tamil', 'Telugu', 'Bengali', 'Marathi'],
          onChanged: (val) => provider.updateUserData(language: val),
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: NeumorphicStyle.containerDecoration(borderRadius: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFA0AEC0).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(LucideIcons.sparkles, color: Color(0xFFA0AEC0), size: 20),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enable Festival Awareness',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Get mindful eating tips during festivals',
                      style: TextStyle(color: Color(0xFF718096), fontSize: 12),
                    ),
                  ],
                ),
              ),
              Switch(
                value: provider.festivalMode,
                onChanged: (val) => provider.updateUserData(festivalMode: val),
                activeColor: const Color(0xFF48BB78),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF48BB78).withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF48BB78).withOpacity(0.2)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'You\'re all set!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 4),
              Text(
                'Start your personalized nutrition journey with Nuvion',
                style: TextStyle(color: Color(0xFF718096), fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1A202C)),
      ),
    );
  }

  Widget _buildTextField({
    required String initialValue,
    required String hintText,
    required Function(String) onChanged,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      onChanged: onChanged,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        fillColor: Colors.white,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required Function(String) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: const Text('Select'),
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
        ),
      ),
    );
  }

  Widget _buildSegmentedControl({
    required List<String> options,
    required String selected,
    required Function(String) onSelected,
    required Color color,
  }) {
    return Row(
      children: options.map((option) {
        final isSelected = selected == option;
        return Expanded(
          child: GestureDetector(
            onTap: () => onSelected(option),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: isSelected ? color.withOpacity(0.1) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? color : const Color(0xFFE5E5E5),
                  width: 2,
                ),
              ),
              child: Text(
                option,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isSelected ? color : const Color(0xFF718096),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
