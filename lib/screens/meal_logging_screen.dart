import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/neumorphic_style.dart';

class MealLoggingScreen extends StatefulWidget {
  final String initialMode;
  const MealLoggingScreen({super.key, this.initialMode = 'camera'});

  @override
  State<MealLoggingScreen> createState() => _MealLoggingScreenState();
}

class _MealLoggingScreenState extends State<MealLoggingScreen> {
  late String _mode;
  bool _isRecording = false;
  bool _showCamera = false;
  final TextEditingController _textController = TextEditingController();

  final List<Map<String, dynamic>> _items = [
    {'name': 'Dal Tadka', 'calories': 180, 'protein': 12, 'carbs': 20, 'fat': 6, 'portion': 1.0},
    {'name': 'Roti (2 pcs)', 'calories': 140, 'protein': 4, 'carbs': 30, 'fat': 2, 'portion': 1.0},
    {'name': 'Mixed Veg Sabzi', 'calories': 120, 'protein': 3, 'carbs': 15, 'fat': 5, 'portion': 1.0},
    {'name': 'Rice', 'calories': 200, 'protein': 4, 'carbs': 45, 'fat': 0.5, 'portion': 1.0},
  ];

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
  }

  void _updatePortion(int index, double change) {
    setState(() {
      _items[index]['portion'] = (_items[index]['portion'] + change).clamp(0.5, 5.0);
    });
  }

  double get _totalCalories {
    return _items.fold(0, (sum, item) => sum + (item['calories'] * item['portion']));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E5EC),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInputMode(),
                  const SizedBox(height: 32),
                  const Text(
                    'Detected Items',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ..._items.asMap().entries.map((entry) => _buildItemCard(entry.key, entry.value)),
                  const SizedBox(height: 32),
                  _buildSummary(),
                  const SizedBox(height: 24),
                  _buildSaveButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF5A67D8),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 24),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              const Text(
                'Log Your Meal',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildModeTab('camera', LucideIcons.camera, 'Camera', const Color(0xFF5A67D8)),
                const SizedBox(width: 12),
                _buildModeTab('voice', LucideIcons.mic, 'Voice', const Color(0xFF48BB78)),
                const SizedBox(width: 12),
                _buildModeTab('text', LucideIcons.type, 'Text', const Color(0xFFA0AEC0)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeTab(String mode, IconData icon, String label, Color color) {
    final isActive = _mode == mode;
    return GestureDetector(
      onTap: () => setState(() => _mode = mode),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(30),
          boxShadow: isActive ? [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)] : [],
        ),
        child: Row(
          children: [
            Icon(icon, color: isActive ? color : Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: isActive ? color : Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildInputMode() {
    switch (_mode) {
      case 'camera':
        return _buildCameraInput();
      case 'voice':
        return _buildVoiceInput();
      case 'text':
        return _buildTextInput();
      default:
        return Container();
    }
  }

  Widget _buildCameraInput() {
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Container(
        width: double.infinity,
        decoration: NeumorphicStyle.containerDecoration(),
        child: _showCamera
            ? Container(
              color: Colors.black,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  Positioned(
                    bottom: 24,
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF5A67D8), width: 4),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : GestureDetector(
              onTap: () => setState(() => _showCamera = true),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFF5A67D8).withOpacity(0.05), const Color(0xFFA0AEC0).withOpacity(0.05)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(color: Color(0xFF5A67D8), shape: BoxShape.circle),
                      child: const Icon(LucideIcons.camera, color: Colors.white, size: 32),
                    ),
                    const SizedBox(height: 16),
                    const Text('Tap to capture your thali', style: TextStyle(fontWeight: FontWeight.bold)),
                    const Text('AI will detect all dishes automatically', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
                  ],
                ),
              ),
            ),
      ),
    );
  }

  Widget _buildVoiceInput() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _isRecording = !_isRecording),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: _isRecording ? const Color(0xFFE53E3E) : const Color(0xFF48BB78),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.mic, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(height: 16),
          Text(_isRecording ? 'Listening...' : 'Tap to speak', style: const TextStyle(fontWeight: FontWeight.bold)),
          const Text('Say "I ate 2 rotis with dal and sabzi"', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
          if (_isRecording)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) => _buildVoicePulse(index)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildVoicePulse(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 4,
      height: 20 + (index % 2 == 0 ? 10 : 0).toDouble(),
      decoration: BoxDecoration(color: const Color(0xFF48BB78), borderRadius: BorderRadius.circular(2)),
    );
  }

  Widget _buildTextInput() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _textController,
            decoration: InputDecoration(
              hintText: 'Type your meal (e.g., 2 rotis, dal, sabzi)',
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFE5E5E5))),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Quick suggestions:', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Paneer tikka', 'Dal makhani', 'Biryani', 'Idli sambar'].map((s) {
              return GestureDetector(
                onTap: () => setState(() => _textController.text = s),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFF5A67D8).withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                  child: Text(s, style: const TextStyle(color: Color(0xFF5A67D8), fontSize: 12)),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(int index, Map<String, dynamic> item) {
    final portion = item['portion'] as double;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: NeumorphicStyle.containerDecoration(borderRadius: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(
                      '${(item['calories'] * portion).round()} kcal • P: ${(item['protein'] * portion).round()}g • C: ${(item['carbs'] * portion).round()}g • F: ${(item['fat'] * portion).round()}g',
                      style: const TextStyle(color: Color(0xFF718096), fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Portion Size', style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(LucideIcons.minus, size: 16),
                    onPressed: () => _updatePortion(index, -0.5),
                  ),
                  Text('${portion}x', style: const TextStyle(fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(LucideIcons.plus, size: 16),
                    onPressed: () => _updatePortion(index, 0.5),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF48BB78),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Calories', style: TextStyle(color: Colors.white, fontSize: 16)),
              Text('${_totalCalories.round()} kcal', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.73,
              backgroundColor: Colors.white.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 12),
          const Text('73% of daily goal remaining', style: TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(LucideIcons.check, color: Colors.white),
        label: const Text('Save Meal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5A67D8),
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
      ),
    );
  }
}
