import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/neumorphic_style.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  String _activeFilter = 'All';
  String _searchQuery = '';

  final List<String> _filters = ['All', '<300 kcal', 'High Protein', 'Regional', 'Festive'];

  final List<Map<String, dynamic>> _recipes = [
    {
      'id': 1,
      'name': 'Moong Dal Khichdi',
      'calories': 245,
      'protein': 12,
      'time': '25 min',
      'category': 'Regional',
      'isSmartSwap': false,
      'tags': ['Comfort Food', 'Easy Digest']
    },
    {
      'id': 2,
      'name': 'Paneer Tikka Wrap',
      'calories': 320,
      'protein': 22,
      'time': '15 min',
      'category': 'High Protein',
      'isSmartSwap': true,
      'tags': ['Quick', 'High Protein']
    },
    {
      'id': 3,
      'name': 'Palak Paneer',
      'calories': 280,
      'protein': 15,
      'time': '30 min',
      'category': 'Regional',
      'isSmartSwap': false,
      'tags': ['Iron Rich', 'North Indian']
    },
    {
      'id': 4,
      'name': 'Ragi Dosa',
      'calories': 120,
      'protein': 6,
      'time': '20 min',
      'category': '<300 kcal',
      'isSmartSwap': true,
      'tags': ['Low Cal', 'Millet']
    },
    {
      'id': 5,
      'name': 'Baked Gujiya',
      'calories': 180,
      'protein': 5,
      'time': '40 min',
      'category': 'Festive',
      'isSmartSwap': true,
      'tags': ['Festival', 'Healthy Swap']
    },
    {
      'id': 6,
      'name': 'Grilled Tandoori Chicken',
      'calories': 290,
      'protein': 35,
      'time': '35 min',
      'category': 'High Protein',
      'isSmartSwap': false,
      'tags': ['High Protein', 'Grilled']
    }
  ];

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = _recipes.where((recipe) {
      final matchesFilter = _activeFilter == 'All' || recipe['category'] == _activeFilter;
      final matchesSearch = recipe['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();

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
                  _buildFilters(),
                  const SizedBox(height: 24),
                  _buildSmartSwapHighlight(),
                  const SizedBox(height: 24),
                  ...filteredRecipes.map((recipe) => _buildRecipeCard(recipe)),
                  if (filteredRecipes.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(child: Text('No recipes found.', style: TextStyle(color: Color(0xFF718096)))),
                    ),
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
                'Recipes & Meal Plans',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFE0E5EC),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                const BoxShadow(
                  color: Color(0xFFA3B1C6),
                  offset: Offset(4, 4),
                  blurRadius: 8,
                ),
                const BoxShadow(
                  color: Colors.white,
                  offset: Offset(-4, -4),
                  blurRadius: 8,
                ),
              ],
            ),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: const InputDecoration(
                icon: Icon(LucideIcons.search, color: Color(0xFF718096), size: 20),
                hintText: 'Search by dish or calories...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = _activeFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _activeFilter = filter),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF5A67D8) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isSelected ? Colors.transparent : const Color(0xFFE5E5E5)),
                ),
                alignment: Alignment.center,
                child: Text(
                  filter,
                  style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF718096), fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSmartSwapHighlight() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFA0AEC0).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFA0AEC0).withOpacity(0.2)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(LucideIcons.sparkles, color: Color(0xFFA0AEC0), size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Smart Swap Suggestions', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Recipes marked with ✨ are healthier alternatives to traditional dishes',
                    style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeCard(Map<String, dynamic> recipe) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: NeumorphicStyle.containerDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  image: DecorationImage(
                    image: NetworkImage('https://source.unsplash.com/featured/400x300/?${recipe['name'].toString().replaceAll(' ', ',')},indian,food'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (recipe['isSmartSwap'])
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: const Color(0xFFA0AEC0), borderRadius: BorderRadius.circular(20)),
                    child: const Row(
                      children: [
                        Icon(LucideIcons.sparkles, color: Colors.white, size: 12),
                        SizedBox(width: 4),
                        Text('Smart Swap', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(recipe['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Row(
                      children: [
                        const Icon(LucideIcons.flame, color: Color(0xFF5A67D8), size: 16),
                        const SizedBox(width: 4),
                        Text('${recipe['calories']} kcal', style: const TextStyle(fontSize: 12, color: Color(0xFF5A67D8), fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Text('P: ${recipe['protein']}g', style: const TextStyle(fontSize: 12, color: Color(0xFF48BB78), fontWeight: FontWeight.bold)),
                    const SizedBox(width: 16),
                    Row(
                      children: [
                        const Icon(LucideIcons.clock, color: Color(0xFF718096), size: 16),
                        const SizedBox(width: 4),
                        Text(recipe['time'], style: const TextStyle(fontSize: 12, color: Color(0xFF718096))),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: (recipe['tags'] as List).map((tag) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFF48BB78).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                        child: Text(tag, style: const TextStyle(color: Color(0xFF48BB78), fontSize: 10)),
                      )).toList(),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(LucideIcons.plus, size: 18, color: Colors.white),
                    label: const Text('Add to Meal Plan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5A67D8),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
