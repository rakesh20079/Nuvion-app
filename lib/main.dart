import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/supabase_config.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/setup_wizard.dart';
import 'screens/meal_logging_screen.dart';
import 'screens/festival_mode_screen.dart';
import 'screens/coach_screen.dart';
import 'screens/stats_screen.dart';
import 'screens/recipes_screen.dart';
import 'screens/community_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: SupabaseConfig.supabaseUrl,
    anonKey: SupabaseConfig.publicAnonKey,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserDataProvider()),
      ],
      child: const NuvionApp(),
    ),
  );
}

class UserDataProvider extends ChangeNotifier {
  String name = '';
  String age = '';
  String gender = '';
  String height = '';
  String weight = '';
  String goal = '';
  String dietType = '';
  String region = '';
  String language = 'English';
  String email = '';
  bool festivalMode = false;
  int hydrationGlasses = 6;
  int hydrationGoal = 8;
  int calorieGoal = 2000;
  List<Map<String, dynamic>> exercises = [
    {'name': 'Morning Walk', 'duration': 30, 'calories': 120, 'time': '7:00 AM'},
    {'name': 'Yoga', 'duration': 20, 'calories': 80, 'time': '6:30 PM'},
  ];

  void updateUserData({
    String? name,
    String? age,
    String? gender,
    String? height,
    String? weight,
    String? goal,
    String? dietType,
    String? region,
    String? language,
    bool? festivalMode,
    int? calorieGoal,
  }) {
    if (name != null) this.name = name;
    if (age != null) this.age = age;
    if (gender != null) this.gender = gender;
    if (height != null) this.height = height;
    if (weight != null) this.weight = weight;
    if (goal != null) this.goal = goal;
    if (dietType != null) this.dietType = dietType;
    if (region != null) this.region = region;
    if (language != null) this.language = language;
    if (festivalMode != null) this.festivalMode = festivalMode;
    if (calorieGoal != null) this.calorieGoal = calorieGoal;
    notifyListeners();
  }

  void setFestivalMode(bool value) {
    festivalMode = value;
    notifyListeners();
  }

  void setHydration(int glasses) {
    hydrationGlasses = glasses;
    notifyListeners();
  }

  void addExercise(Map<String, dynamic> exercise) {
    exercises.add(exercise);
    notifyListeners();
  }
}

class NuvionApp extends StatelessWidget {
  const NuvionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nuvion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF48BB78),
          primary: const Color(0xFF48BB78),
          secondary: const Color(0xFF5A67D8),
          tertiary: const Color(0xFFA0AEC0),
          surface: const Color(0xFFE0E5EC),
        ),
        textTheme: GoogleFonts.outfitTextTheme(),
        useMaterial3: true,
      ),
      onGenerateRoute: (settings) {
        if (settings.name == '/meal-logging') {
          final mode = settings.arguments as String? ?? 'camera';
          return MaterialPageRoute(
            builder: (context) => MealLoggingScreen(initialMode: mode),
          );
        }
        return null;
      },
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/setup': (context) => const SetupWizard(),
        '/home': (context) => const HomeScreen(),
        '/festival': (context) => FestivalModeScreen(),
        '/coach': (context) => const CoachScreen(),
        '/stats': (context) => const StatsScreen(),
        '/recipes': (context) => const RecipesScreen(),
        '/community': (context) => CommunityScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
