import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:fl_chart/fl_chart.dart';
import '../main.dart';
import '../utils/neumorphic_style.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  String _timeFrame = '7D';
  bool _showExerciseForm = false;
  final TextEditingController _exerciseNameController = TextEditingController();
  final TextEditingController _exerciseDurationController = TextEditingController();

  void _handleAddExercise(UserDataProvider provider) {
    if (_exerciseNameController.text.isNotEmpty && _exerciseDurationController.text.isNotEmpty) {
      final duration = int.tryParse(_exerciseDurationController.text) ?? 0;
      final calories = (duration * 4);
      final now = DateTime.now();
      final time = "${now.hour > 12 ? now.hour - 12 : now.hour}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}";

      provider.addExercise({
        'name': _exerciseNameController.text,
        'duration': duration,
        'calories': calories,
        'time': time,
      });

      _exerciseNameController.clear();
      _exerciseDurationController.clear();
      setState(() {
        _showExerciseForm = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserDataProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFE0E5EC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCalorieTrend(),
                  const SizedBox(height: 24),
                  _buildMacroDistribution(),
                  const SizedBox(height: 24),
                  _buildWeightProgress(),
                  const SizedBox(height: 24),
                  _buildPhysicalActivity(provider),
                  const SizedBox(height: 24),
                  _buildMealSection(),
                  const SizedBox(height: 24),
                  _buildWeeklyInsights(),
                  const SizedBox(height: 24),
                  _buildHydrationToday(provider),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF5A67D8),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Stats & Insights',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                child: const Row(
                  children: [
                    Icon(LucideIcons.calendar, color: Colors.white, size: 14),
                    SizedBox(width: 4),
                    Text('This Week', style: TextStyle(color: Colors.white, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildQuickStat('Avg Calories', '1,895'),
              const SizedBox(width: 12),
              _buildQuickStat('Active Days', '7/7'),
              const SizedBox(width: 12),
              _buildQuickStat('Weight Lost', '1.2 kg'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStat(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            Text(label, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 10)),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildCalorieTrend() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Calorie Trend', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              _buildTimeFrameSelector(),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 500),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                        if (value.toInt() >= 0 && value.toInt() < days.length) {
                          return Text(days[value.toInt()], style: const TextStyle(color: Color(0xFF718096), fontSize: 10));
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 1850),
                      FlSpot(1, 2100),
                      FlSpot(2, 1920),
                      FlSpot(3, 1780),
                      FlSpot(4, 2050),
                      FlSpot(5, 1650),
                      FlSpot(6, 1920),
                    ],
                    isCurved: true,
                    color: const Color(0xFF48BB78),
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: true, color: const Color(0xFF48BB78).withOpacity(0.1)),
                  ),
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 2000),
                      FlSpot(6, 2000),
                    ],
                    isCurved: false,
                    color: const Color(0xFFA0AEC0),
                    barWidth: 2,
                    dashArray: [5, 5],
                    dotData: const FlDotData(show: false),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeFrameSelector() {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: ['7D', '1M', '6M', '1Y'].map((t) {
          final isSelected = _timeFrame == t;
          return GestureDetector(
            onTap: () => setState(() => _timeFrame = t),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF5A67D8) : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(t, style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF718096), fontSize: 10)),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMacroDistribution() {
    final data = [
      {'name': 'Protein', 'value': 25.0, 'color': const Color(0xFF48BB78)},
      {'name': 'Carbs', 'value': 50.0, 'color': const Color(0xFFA0AEC0)},
      {'name': 'Fat', 'value': 25.0, 'color': const Color(0xFF5A67D8)},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Macro Distribution', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 4,
                    centerSpaceRadius: 30,
                    sections: data.map((d) => PieChartSectionData(
                      color: d['color'] as Color,
                      value: d['value'] as double,
                      title: '',
                      radius: 30,
                    )).toList(),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: data.map((d) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(width: 10, height: 10, decoration: BoxDecoration(color: d['color'] as Color, shape: BoxShape.circle)),
                            const SizedBox(width: 8),
                            Text(d['name'] as String, style: const TextStyle(color: Color(0xFF718096), fontSize: 12)),
                          ],
                        ),
                        Text('${(d['value'] as double).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeightProgress() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Weight Progress', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 24),
          SizedBox(
            height: 150,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: true, drawVerticalLine: false),
                titlesData: const FlTitlesData(
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0, 72), FlSpot(1, 71.5), FlSpot(2, 71.2), FlSpot(3, 70.8)],
                    isCurved: true,
                    color: const Color(0xFF5A67D8),
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhysicalActivity(UserDataProvider provider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Physical Activity', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              GestureDetector(
                onTap: () => setState(() => _showExerciseForm = !_showExerciseForm),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5A67D8).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(_showExerciseForm ? 'Cancel' : '+ Add',
                      style: const TextStyle(color: Color(0xFF5A67D8), fontSize: 12)),
                ),
              ),
            ],
          ),
          
          if (_showExerciseForm) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _exerciseNameController,
              decoration: InputDecoration(
                hintText: 'Exercise name',
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _exerciseDurationController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Duration (min)',
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => _handleAddExercise(provider),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5A67D8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Add Exercise', style: TextStyle(color: Colors.white)),
            ),
          ],
          
          const SizedBox(height: 16),
          if (provider.exercises.isEmpty)
            const Center(child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('No activities logged today', style: TextStyle(color: Color(0xFF718096))),
            ))
          else
            Column(
              children: [
                ...provider.exercises.map((ex) => _buildExerciseItem(ex['name'], ex['time'], ex['duration'], ex['calories'])),
                const Divider(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Calories Burned', style: TextStyle(color: Color(0xFF718096))),
                    Text('${provider.exercises.fold(0, (sum, ex) => sum + (ex["calories"] as int))} kcal',
                        style: const TextStyle(color: Color(0xFF5A67D8), fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildExerciseItem(String name, String time, int duration, int kcal) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: const Color(0xFF5A67D8).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: const Icon(LucideIcons.activity, color: Color(0xFF5A67D8), size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('$time • $duration min', style: const TextStyle(color: Color(0xFF718096), fontSize: 12)),
                ],
              ),
            ],
          ),
          Text('$kcal kcal', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF5A67D8))),
        ],
      ),
    );
  }

  Widget _buildWeeklyInsights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Weekly Insights', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        _buildInsightCard('Great protein intake!', 'You\'ve consistently met your protein goals this week', const Color(0xFF48BB78), LucideIcons.trendingUp),
        const SizedBox(height: 12),
        _buildInsightCard('Your dinners need attention', 'Dinners are averaging 10% above target. Try lighter options', const Color(0xFFA0AEC0), LucideIcons.trendingDown),
      ],
    );
  }

  Widget _buildInsightCard(String title, String subtitle, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(color: Color(0xFF718096), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHydrationToday(UserDataProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF48BB78),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Hydration Today', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Text('${provider.hydrationGlasses} / ${provider.hydrationGoal}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(provider.hydrationGoal, (index) {
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  height: 8,
                  decoration: BoxDecoration(
                    color: index < provider.hydrationGlasses ? Colors.white : Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Text('${provider.hydrationGoal - provider.hydrationGlasses} more glasses to go!', style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMealSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Today\'s Activity',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF48BB78).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '3/3 meals logged',
                  style: TextStyle(color: Color(0xFF48BB78), fontSize: 10),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildMealItem(
            'Breakfast',
            '8:30 AM',
            450,
            LucideIcons.sunrise,
            const Color(0xFFA0AEC0),
          ),
          _buildMealItem(
            'Lunch',
            '1:15 PM',
            620,
            LucideIcons.sun,
            const Color(0xFF5A67D8),
          ),
          _buildMealItem(
            'Dinner',
            '7:45 PM',
            380,
            LucideIcons.moon,
            const Color(0xFF48BB78),
          ),
        ],
      ),
    );
  }

  Widget _buildMealItem(
    String title,
    String time,
    int kcal,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '$time • $kcal kcal',
                    style: const TextStyle(
                      color: Color(0xFF718096),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Icon(Icons.check_circle, color: Color(0xFF48BB78), size: 20),
        ],
      ),
    );
  }
}
