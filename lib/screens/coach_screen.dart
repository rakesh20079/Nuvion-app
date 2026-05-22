import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../main.dart';
import '../services/coach_service.dart';

class CoachScreen extends StatefulWidget {
  const CoachScreen({super.key});

  @override
  State<CoachScreen> createState() => _CoachScreenState();
}

class Message {
  final String text;
  final String sender;
  final String time;

  Message({required this.text, required this.sender, required this.time});
}

class _CoachScreenState extends State<CoachScreen> {
  final List<Message> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<UserDataProvider>(context, listen: false);
      setState(() {
        _messages.add(Message(
          text: "Hello${provider.name.isNotEmpty ? ' ' + provider.name : ''}! I'm your Nuvion Coach 🌿 I can help you:\n\n• Update your goals (calories, weight, water intake)\n• Track your nutrition progress\n• Get personalized meal suggestions\n• Answer nutrition questions\n\nTry saying: 'Set my calorie goal to 2200' or 'Show my settings'",
          sender: 'coach',
          time: DateFormat('hh:mm a').format(DateTime.now()),
        ));
      });
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSend([String? text]) {
    final messageText = text ?? _controller.text;
    if (messageText.trim().isEmpty) return;

    final provider = Provider.of<UserDataProvider>(context, listen: false);

    setState(() {
      _messages.add(Message(
        text: messageText,
        sender: 'user',
        time: DateFormat('hh:mm a').format(DateTime.now()),
      ));
      if (text == null) _controller.clear();
    });

    _scrollToBottom();

    // Process with AI
    Future.delayed(const Duration(milliseconds: 800), () {
      final userData = {
        'name': provider.name,
        'weight': provider.weight,
        'region': provider.region,
        'calorieGoal': 2000, // Placeholder
        'hydrationGoal': provider.hydrationGoal,
      };

      final response = CoachService.processMessage(messageText, userData);

      if (response.action == 'update_setting' && response.updates != null) {
        final updates = response.updates!;
        provider.updateUserData(
          name: updates['name'],
          age: updates['age'],
          goal: updates['goal'],
          calorieGoal: updates['calorieGoal'],
        );
        if (updates['hydrationGoal'] != null) {
          provider.hydrationGoal = updates['hydrationGoal'];
        }
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Settings updated successfully!'), backgroundColor: Color(0xFF48BB78)),
        );
      }

      setState(() {
        _messages.add(Message(
          text: response.text,
          sender: 'coach',
          time: DateFormat('hh:mm a').format(DateTime.now()),
        ));
      });
      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E5EC),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(24),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUser = message.sender == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
                    decoration: BoxDecoration(
                      color: isUser ? const Color(0xFF5A67D8) : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(20),
                        topRight: const Radius.circular(20),
                        bottomLeft: isUser ? const Radius.circular(20) : const Radius.circular(4),
                        bottomRight: isUser ? const Radius.circular(4) : const Radius.circular(20),
                      ),
                      boxShadow: [
                        const BoxShadow(
                          color: Color(0xFFA3B1C6),
                          offset: Offset(2, 2),
                          blurRadius: 4,
                        ),
                        const BoxShadow(
                          color: Colors.white,
                          offset: Offset(-2, -2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Text(
                          message.text,
                          style: TextStyle(color: isUser ? Colors.white : const Color(0xFF1A202C), fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          message.time,
                          style: TextStyle(color: isUser ? Colors.white70 : const Color(0xFF718096), fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          _buildQuickReplies(),
          _buildInput(),
        ],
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
      child: Row(
        children: [
          IconButton(
            icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(LucideIcons.leaf, color: Color(0xFF48BB78), size: 24),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Color(0xFF5A67D8), shape: BoxShape.circle),
                    child: const Icon(LucideIcons.heart, color: Colors.white, size: 8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Nuvion Coach', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              Text('Always here to help', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickReplies() {
    final replies = ['Show my settings', 'Set calorie goal', 'Suggest dinner', 'Water intake', 'Update weight goal'];
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: replies.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              label: Text(replies[index]),
              labelStyle: const TextStyle(color: Color(0xFF48BB78), fontSize: 12),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: Color(0xFF48BB78), width: 0.5),
              ),
              onPressed: () => _handleSend(replies[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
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
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(hintText: 'Ask me anything...', border: InputBorder.none),
                      onSubmitted: (_) => _handleSend(),
                    ),
                  ),
                  const Icon(LucideIcons.mic, color: Color(0xFF48BB78), size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _handleSend,
            child: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(color: Color(0xFF48BB78), shape: BoxShape.circle),
              child: const Icon(LucideIcons.send, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
