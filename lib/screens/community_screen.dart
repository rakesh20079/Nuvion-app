import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/neumorphic_style.dart';

class CommunityScreen extends StatelessWidget {
  CommunityScreen({super.key});

  final List<Map<String, dynamic>> challenges = [
    {
      'id': 1,
      'name': '#GreenWeek',
      'description': 'Eat 5 green vegetables every day for a week',
      'participants': 2847,
      'daysLeft': 4,
      'progress': 60,
      'icon': LucideIcons.leaf,
      'color': Color(0xFF48BB78)
    },
    {
      'id': 2,
      'name': '#SugarFree5',
      'description': 'Stay sugar-free for 5 consecutive days',
      'participants': 1923,
      'daysLeft': 2,
      'progress': 40,
      'icon': LucideIcons.cookie,
      'color': Color(0xFF5A67D8)
    },
    {
      'id': 3,
      'name': '#MilletMarch',
      'description': 'Include millet-based dishes in 10 meals',
      'participants': 3421,
      'daysLeft': 7,
      'progress': 30,
      'icon': LucideIcons.wheat,
      'color': Color(0xFFA0AEC0)
    },
    {
      'id': 4,
      'name': '#Hydration100',
      'description': 'Drink 8 glasses of water daily for 100 days',
      'participants': 5234,
      'daysLeft': 12,
      'progress': 85,
      'icon': LucideIcons.droplets,
      'color': Color(0xFF2F855A)
    }
  ];

  final List<Map<String, dynamic>> leaderboard = const [
    {'rank': 1, 'name': 'Priya K.', 'streak': 45, 'points': 2340},
    {'rank': 2, 'name': 'Rahul M.', 'streak': 42, 'points': 2180},
    {'rank': 3, 'name': 'Anjali S.', 'streak': 38, 'points': 1950},
    {'rank': 4, 'name': 'You', 'streak': 35, 'points': 1820},
    {'rank': 5, 'name': 'Vikram P.', 'streak': 33, 'points': 1690}
  ];

  @override
  Widget build(BuildContext context) {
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
                  _buildSectionTitle(LucideIcons.trophy, 'Active Challenges', const Color(0xFFA0AEC0)),
                  const SizedBox(height: 16),
                  ...challenges.map((c) => _buildChallengeCard(c)),
                  const SizedBox(height: 32),
                  _buildSectionTitle(LucideIcons.trendingUp, 'This Week\'s Leaderboard', const Color(0xFF5A67D8)),
                  const SizedBox(height: 16),
                  _buildLeaderboard(),
                  const SizedBox(height: 32),
                  _buildCommunityImpact(),
                  const SizedBox(height: 24),
                  _buildBrowseButton(),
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
        color: Color(0xFF48BB78),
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
                'Community & Challenges',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(24)),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your Current Streak', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Row(
                      children: [
                        Icon(LucideIcons.flame, color: Color(0xFFA0AEC0), size: 24),
                        SizedBox(width: 8),
                        Text('35 Days', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Total Points', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text('1,820', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(IconData icon, String title, Color iconColor) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildChallengeCard(Map<String, dynamic> challenge) {
    final color = challenge['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            alignment: Alignment.center,
            child: Icon(challenge['icon'] as IconData, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(challenge['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(challenge['description'], style: const TextStyle(color: Color(0xFF718096), fontSize: 12)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(LucideIcons.users, size: 12, color: Color(0xFF718096)),
                    const SizedBox(width: 4),
                    Text('${challenge['participants']} joined', style: const TextStyle(color: Color(0xFF718096), fontSize: 10)),
                    const SizedBox(width: 12),
                    Text('${challenge['daysLeft']} days left', style: const TextStyle(color: Color(0xFF718096), fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Your Progress', style: TextStyle(color: Color(0xFF718096), fontSize: 10)),
                    Text('${challenge['progress']}%', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: challenge['progress'] / 100,
                    backgroundColor: const Color(0xFFF5F5F5),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: color, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text('View Details', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboard() {
    return Container(
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        children: leaderboard.asMap().entries.map((entry) {
          final index = entry.key;
          final user = entry.value;
          final isMe = user['name'] == 'You';
          final rank = user['rank'];

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFF5A67D8).withOpacity(0.1) : Colors.transparent,
              border: index != leaderboard.length - 1 ? const Border(bottom: BorderSide(color: Color(0xFFE5E5E5))) : null,
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: rank == 1 ? const Color(0xFFA0AEC0) : rank == 2 ? const Color(0xFFC0C0C0) : rank == 3 ? const Color(0xFFCD7F32) : const Color(0xFFF5F5F5),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text('$rank', style: TextStyle(color: rank <= 3 ? Colors.white : const Color(0xFF718096), fontWeight: FontWeight.bold, fontSize: 12)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(user['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                          if (isMe) const Text(' (You)', style: TextStyle(color: Color(0xFF5A67D8), fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(LucideIcons.flame, color: Color(0xFF5A67D8), size: 12),
                          const SizedBox(width: 4),
                          Text('${user['streak']} day streak', style: const TextStyle(color: Color(0xFF718096), fontSize: 10)),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('${user['points']}', style: const TextStyle(color: Color(0xFF48BB78), fontWeight: FontWeight.bold, fontSize: 14)),
                    const Text('points', style: TextStyle(color: Color(0xFF718096), fontSize: 10)),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCommunityImpact() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF5A67D8),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(LucideIcons.heart, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text('Community Impact', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            children: [
              _buildImpactItem('12.4K', 'Active Members'),
              _buildImpactItem('45K', 'Meals Logged'),
              _buildImpactItem('8.2K', 'Goals Achieved'),
              _buildImpactItem('320', 'Active Challenges'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImpactItem(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
      ],
    );
  }

  Widget _buildBrowseButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(LucideIcons.trophy, color: Colors.white),
        label: const Text('Browse More Challenges', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF48BB78),
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
      ),
    );
  }
}
