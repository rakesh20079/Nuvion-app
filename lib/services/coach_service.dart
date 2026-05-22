import 'dart:math';

class CoachResponse {
  final String text;
  final String? action;
  final Map<String, dynamic>? updates;

  CoachResponse({required this.text, this.action, this.updates});
}

class CoachService {
  static CoachResponse processMessage(String message, Map<String, dynamic> userData) {
    final lowerMessage = message.toLowerCase().trim();

    // Personal Information Updates
    if (lowerMessage.contains('change') && lowerMessage.contains('name')) {
      final nameRegExp = RegExp(r"name (?:to|is) ([a-zA-Z ]+)", caseSensitive: false);
      final match = nameRegExp.firstMatch(message);
      if (match != null) {
        final name = match.group(1)!.trim();
        return CoachResponse(
          text: "Your personal information has been updated successfully. Welcome, $name! 🌿",
          action: 'update_setting',
          updates: {'name': name},
        );
      }
      return CoachResponse(text: "I'd be happy to help you change your name! Please tell me your new name. For example: 'Change my name to Priya'");
    }

    if (lowerMessage.contains('update') && lowerMessage.contains('age')) {
      final ageRegExp = RegExp(r"age (?:to|is) (\d+)", caseSensitive: false);
      final match = ageRegExp.firstMatch(message);
      if (match != null) {
        final age = int.tryParse(match.group(1)!) ?? 0;
        if (age < 5 || age > 120) {
          return CoachResponse(text: "Please enter a valid age between 5 and 120 years.");
        }
        return CoachResponse(
          text: "Your personal information has been updated successfully. Age set to $age years.",
          action: 'update_setting',
          updates: {'age': age.toString()},
        );
      }
      return CoachResponse(text: "I can help you update your age! Please tell me your age. For example: 'Update my age to 28'");
    }

    // Calorie Goal Updates
    if ((lowerMessage.contains('set') || lowerMessage.contains('change') || lowerMessage.contains('update')) &&
        (lowerMessage.contains('calorie') || lowerMessage.contains('calories'))) {
      final calorieRegExp = RegExp(r"(?:to|is) (\d+)", caseSensitive: false);
      final match = calorieRegExp.firstMatch(message);
      if (match != null) {
        final calories = int.tryParse(match.group(1)!) ?? 0;
        if (calories < 800 || calories > 5000) {
          return CoachResponse(text: "Please enter a valid calorie goal between 800 and 5000 kcal for your health and safety.");
        }
        return CoachResponse(
          text: "Your daily calorie goal has been updated to $calories kcal. Keep up the great work! 💪",
          action: 'update_setting',
          updates: {'calorieGoal': calories},
        );
      }
      return CoachResponse(text: "I can help you set your calorie goal! Please tell me your target. For example: 'Set my calorie goal to 2200'");
    }

    // Water Goal Updates
    if ((lowerMessage.contains('water') || lowerMessage.contains('hydration')) &&
        (lowerMessage.contains('goal') || lowerMessage.contains('target'))) {
      final waterRegExp = RegExp(r"(\d+)", caseSensitive: false);
      final match = waterRegExp.firstMatch(message);
      if (match != null) {
        final glasses = int.tryParse(match.group(1)!) ?? 0;
        if (glasses < 1 || glasses > 20) {
          return CoachResponse(text: "Please enter a valid water goal between 1 and 20 glasses per day.");
        }
        return CoachResponse(
          text: "Your water intake goal has been updated to $glasses glasses per day. Stay hydrated! 💧",
          action: 'update_setting',
          updates: {'hydrationGoal': glasses},
        );
      }
      return CoachResponse(text: "I can help you set your water goal! How many glasses of water would you like to drink daily? For example: 'Set water goal to 10 glasses'");
    }

    // Weight Goal Updates
    if (lowerMessage.contains('weight') && lowerMessage.contains('goal')) {
      final weightRegExp = RegExp(r"(\d+(?:\.\d+)?)", caseSensitive: false);
      final match = weightRegExp.firstMatch(message);
      if (match != null) {
        final weight = double.tryParse(match.group(1)!) ?? 0.0;
        if (weight < 30 || weight > 300) {
          return CoachResponse(text: "Please enter a valid weight goal between 30 and 300 kg.");
        }
        final currentWeight = double.tryParse(userData['weight'] ?? '70') ?? 70.0;
        final diff = (weight - currentWeight).abs();
        final direction = weight > currentWeight ? 'gain' : 'lose';
        return CoachResponse(
          text: "Weight goal updated to $weight kg! You aim to $direction ${diff.toStringAsFixed(1)} kg. You've got this! 🎯",
          action: 'update_setting',
          updates: {'goal': weight.toString()},
        );
      }
      return CoachResponse(text: "I can help you set your weight goal! What's your target weight in kg? For example: 'Set weight goal to 68 kg'");
    }

    // Meal Suggestions
    if (lowerMessage.contains('suggest') && (lowerMessage.contains('dinner') || lowerMessage.contains('meal'))) {
      final region = userData['region'] ?? 'North Indian';
      final suggestions = {
        'North Indian': 'For dinner, I suggest: 2 rotis with dal tadka, mixed veg sabzi, and a bowl of curd. This gives you ~450 kcal with balanced macros! 🥘',
        'South Indian': 'For dinner, I suggest: 2 idlis with sambar, coconut chutney, and avial. This gives you ~400 kcal with good protein! 🍛',
        'East Indian': 'For dinner, I suggest: Steamed rice with machher jhol (fish curry) and mixed vegetable bhaja. About ~500 kcal! 🐟',
        'West Indian': 'For dinner, I suggest: 2 bajra rotis with aamti dal and bharli vangi. Around ~450 kcal! 🍆',
        'Central Indian': 'For dinner, I suggest: Wheat rotis with dal bafla and seasonal vegetable sabzi. About ~480 kcal! 🌾',
        'Coastal': 'For dinner, I suggest: Fish curry with steamed rice and a side of vegetable thoran. Around ~500 kcal! 🦐'
      };
      return CoachResponse(text: suggestions[region] ?? suggestions['North Indian']!);
    }

    // Default responses
    final helpfulResponses = [
      "I understand! I'm here to help you with your nutrition journey. You can ask me about:\n\n✨ Update settings (calorie goal, weight goal, water intake)\n📊 View your progress\n🍽️ Get meal suggestions\n💪 Track your macros\n\nTry saying: 'Set my calorie goal to 2200' or 'Suggest dinner'",
      "I'm your nutrition coach! I can help you manage your goals and track your progress. Ask me about calories, protein, water intake, or meal suggestions based on your regional preference!",
      "Great question! I'm here to support your wellness journey. You can ask me to update your goals, check your progress, or get personalized meal recommendations. What would you like to know?"
    ];

    return CoachResponse(text: helpfulResponses[Random().nextInt(helpfulResponses.length)]);
  }
}
