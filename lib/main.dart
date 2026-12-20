import 'splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'profile_setup_screen.dart';
import 'create_proposal_screen.dart';
import 'photo_upload_screen.dart';
import 'partner_preferences_screen.dart';
import 'verification_screen.dart';
import 'home_screen.dart';
import 'matches_screen.dart';
import 'profile_details_screen.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';
import 'filter_screen.dart';
import 'subscription_screen.dart';
import 'horoscope_screen.dart';
import 'social_feed_screen.dart';
import 'success_stories_screen.dart';
import 'wedding_services_screen.dart';
import 'security_center_screen.dart';

// Global Theme Mode Controller (Dark & Light)
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(ThemeMode.light);

// Global Primary Color Theme Controller
final ValueNotifier<Color> primaryColorNotifier = ValueNotifier<Color>(const Color(0xFFD81B60));

// Available Matrimony Color Themes
final List<Map<String, dynamic>> matrimonyColors = [
  {"name": "ðŸ’– Crimson Magenta (Default)", "color": const Color(0xFFD81B60)},
  {"name": "ðŸŒ¸ Rose Pink Velvet", "color": const Color(0xFFFF2A6D)},
  {"name": "ðŸ’š Royal Emerald Green", "color": const Color(0xFF00E676)},
  {"name": "ðŸ’œ Imperial Velvet Purple", "color": const Color(0xFFAB47BC)},
  {"name": "ðŸ’™ Sapphire Royal Blue", "color": const Color(0xFF29B6F6)},
  {"name": "ðŸ§¡ Sunset Gold Amber", "color": const Color(0xFFFFB300)},
];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MatchPointApp());
}

class MatchPointApp extends StatelessWidget {
  const MatchPointApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Color>(
      valueListenable: primaryColorNotifier,
      builder: (context, activeColor, _) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: themeModeNotifier,
          builder: (context, currentMode, _) {
            return MaterialApp(
              title: 'Match Point Matrimony',
              debugShowCheckedModeBanner: false,
              themeMode: currentMode,
              theme: ThemeData(
                useMaterial3: true,
                primaryColor: activeColor,
                colorScheme: ColorScheme.fromSeed(
                  seedColor: activeColor,
                  primary: activeColor,
                  secondary: const Color(0xFF880E4F),
                ),
                scaffoldBackgroundColor: const Color(0xFFFFF0F5),
                appBarTheme: AppBarTheme(
                  elevation: 0.5,
                  centerTitle: false,
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black87,
                  titleTextStyle: const TextStyle(
                    color: Colors.black87,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
                primaryColor: activeColor,
                scaffoldBackgroundColor: const Color(0xFF0F0C20),
                colorScheme: ColorScheme.dark(
                  primary: activeColor,
                  secondary: const Color(0xFFFFD700),
                  surface: const Color(0xFF1E102A),
                ),
                appBarTheme: const AppBarTheme(
                  elevation: 0,
                  centerTitle: false,
                  backgroundColor: Color(0xFF1E102A),
                  foregroundColor: Colors.white,
                  titleTextStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              initialRoute: '/',
              routes: {
                '/': (context) => const MatchPointSplashScreen(nextScreen: LoginScreen()),
                '/login': (context) => const LoginScreen(),
                '/signup': (context) => const SignupScreen(),
                '/setup': (context) => const ProfileSetupScreen(),
                '/create_proposal': (context) => const CreateProposalScreen(),
                '/photos': (context) => const PhotoUploadScreen(),
                '/preferences': (context) => const PartnerPreferencesScreen(),
                '/verification': (context) => const VerificationScreen(),
                '/home': (context) => const HomeScreen(),
                '/matches': (context) => const MatchesScreen(),
                '/profile_details': (context) => const ProfileDetailsScreen(),
                '/chat': (context) => const ChatScreen(),
                '/profile': (context) => const ProfileScreen(),
                '/filter': (context) => const FilterScreen(),
                '/subscription': (context) => const SubscriptionScreen(),
                '/horoscope': (context) => const HoroscopeMatchScreen(),
                '/social_feed': (context) => const SocialFeedScreen(),
                '/success_stories': (context) => const SuccessStoriesScreen(),
                '/wedding_services': (context) => const WeddingServicesScreen(),
                '/security_center': (context) => const SecurityCenterScreen(),
              },
            );
          },
        );
      },
    );
  }
}

// Global Color Theme Switcher Sheet Modal Helper
void openColorThemePickerModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Theme.of(context).cardColor,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;

      return Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Select App Theme Color", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            const Divider(),
            const SizedBox(height: 10),

            Column(
              children: matrimonyColors.map((themeObj) {
                final color = themeObj["color"] as Color;
                final name = themeObj["name"] as String;
                final isSelected = primaryColorNotifier.value == color;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: color, radius: 16),
                    title: Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: isDark ? Colors.white : Colors.black87)),
                    trailing: isSelected ? Icon(Icons.check_circle, color: color) : null,
                    onTap: () {
                      primaryColorNotifier.value = color;
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("App Theme Color changed to $name!")),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      );
    },
  );
}



