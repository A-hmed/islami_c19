
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:islami_c19/ui/screens/home/home.dart'; 
import 'package:islami_c19/ui/modules/onboarding/onboarding_screen.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final prefs = await SharedPreferences.getInstance();
  
  // false بنقرأ القيمة: لو شوفنا  الأونبوردنج قبل كده هترجع true، لو أول مرة هترجع 
  final bool onboardingSeen = prefs.getBool('onboarding_seen') ?? false;

  runApp(MyApp(onboardingSeen: onboardingSeen));
}

class MyApp extends StatelessWidget {
  final bool onboardingSeen;
  
  const MyApp({super.key, required this.onboardingSeen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: onboardingSeen ? const HomeScreen() : const OnboardingScreen(),
    );
  }
}