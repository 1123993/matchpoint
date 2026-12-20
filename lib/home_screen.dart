import 'package:flutter/material.dart';
import 'main.dart';
import 'matches_screen.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';
import 'filter_screen.dart';
import 'subscription_screen.dart';
import 'login_screen.dart';
import 'profile_setup_screen.dart';
import 'create_proposal_screen.dart';
import 'photo_upload_screen.dart';
import 'partner_preferences_screen.dart';
import 'verification_screen.dart';
import 'profile_details_screen.dart';
import 'horoscope_screen.dart';
import 'social_feed_screen.dart';
import 'success_stories_screen.dart';
import 'wedding_services_screen.dart';
import 'security_center_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    MatchesScreen(),
    SocialFeedScreen(),
    HoroscopeMatchScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeThemeColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        elevation: 0.5,
        title: Row(
          children: [
            Icon(Icons.favorite, color: activeThemeColor, size: 28),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                "Match Point Matrimony",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  fontSize: 17,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            style: TextButton.styleFrom(
              backgroundColor: activeThemeColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
            icon: const Icon(Icons.add, size: 18, color: Colors.white),
            label: const Text(
              "Post Rishta",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.white,
                fontSize: 13,
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const CreateProposalScreen()),
              );
            },
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: Icon(Icons.palette_outlined, color: activeThemeColor),
            tooltip: "Change App Color Theme",
            onPressed: () => openColorThemePickerModal(context),
          ),
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
              color: isDark ? Colors.amber : const Color(0xFF1E102A),
            ),
            tooltip: isDark ? "Switch to Light Theme" : "Switch to Dark Theme",
            onPressed: () {
              themeModeNotifier.value =
              isDark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
          IconButton(
            icon: Icon(Icons.tune,
                color: isDark ? Colors.white : Colors.black87),
            tooltip: "Filter Proposals",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FilterScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.dashboard_outlined, color: activeThemeColor),
            tooltip: "Open All Screens Menu",
            onPressed: () => _showAllScreensDialog(context),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: activeThemeColor,
        unselectedItemColor: isDark ? Colors.white54 : Colors.grey,
        backgroundColor: Theme.of(context).cardColor,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.style), label: "Proposals"),
          BottomNavigationBarItem(
              icon: Icon(Icons.photo_library), label: "Photo Feed"),
          BottomNavigationBarItem(
              icon: Icon(Icons.auto_awesome), label: "Astro Match"),
          BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline), label: "Interests"),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_box_outlined), label: "My Bio-Data"),
        ],
      ),
    );
  }

  void _showAllScreensDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: MediaQuery.of(context).size.height * 0.85,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Matrimony Screens Gallery",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.palette_outlined,
                            color: Colors.amber),
                        tooltip: "App Color Theme",
                        onPressed: () {
                          Navigator.pop(context);
                          openColorThemePickerModal(context);
                        },
                      ),
                      IconButton(
                        icon: Icon(
                          isDark ? Icons.light_mode : Icons.dark_mode,
                          color: isDark ? Colors.amber : const Color(0xFF1E102A),
                        ),
                        tooltip: "Toggle Theme",
                        onPressed: () {
                          themeModeNotifier.value =
                          isDark ? ThemeMode.light : ThemeMode.dark;
                          Navigator.pop(context);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.close,
                            color: isDark ? Colors.white : Colors.black87),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                "Theme Mode: ${isDark ? 'Dark Obsidian 🌙' : 'Light Rose ☀️'}",
                style: TextStyle(
                  color: isDark ? Colors.white54 : Colors.grey,
                  fontSize: 13,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const Divider(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    _buildScreenTile(
                      context,
                      "1. Post / Find Rishta Proposal",
                      "Enter candidate bio-data, education, profession & requirements",
                      Icons.add_home_work,
                      const CreateProposalScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "2. Matrimony Welcome & Login",
                      "Phone OTP, Google & Email Registration",
                      Icons.login,
                      const LoginScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "3. Create Bio-Data Profile",
                      "Religion, Caste, Profession & Personal Info",
                      Icons.person_add_outlined,
                      const ProfileSetupScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "4. Upload Photo Bio-Data",
                      "Verified Profile Picture & Family Gallery",
                      Icons.add_a_photo_outlined,
                      const PhotoUploadScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "5. Partner Preferences",
                      "Age, Religion, Caste, Education & Location",
                      Icons.tune_outlined,
                      const PartnerPreferencesScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "6. Government ID Verification",
                      "Verified Badge & Security Step",
                      Icons.verified_outlined,
                      const VerificationScreen(),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context)
                            .primaryColor
                            .withValues(alpha: 0.2),
                        child: Icon(Icons.home_outlined,
                            color: Theme.of(context).primaryColor),
                      ),
                      title: Text(
                        "7. Matrimony Proposals Feed",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                          fontSize: 15,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      subtitle: Text(
                        "Switch to Proposals Tab",
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: isDark ? Colors.white54 : Colors.black54,
                        ),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios,
                          size: 14, color: isDark ? Colors.white54 : Colors.grey),
                      onTap: () {
                        setState(() => _currentIndex = 0);
                        Navigator.pop(context);
                      },
                    ),
                    _buildScreenTile(
                      context,
                      "8. Candidate Bio-Data Details",
                      "Full Matrimony Bio-Data, Kundali & Family",
                      Icons.badge_outlined,
                      const ProfileDetailsScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "9. Proposals & Messages Inbox",
                      "Express Interest, Contact Family & Chat",
                      Icons.chat_outlined,
                      const ChatScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "10. My Matrimony Profile",
                      "Personal Bio-Data & VIP Subscription",
                      Icons.account_circle_outlined,
                      const ProfileScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "11. Filter Proposals Screen",
                      "Filter by Religion, Caste, Education & Income",
                      Icons.filter_alt_outlined,
                      const FilterScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "12. VIP Membership Plans",
                      "Gold, Diamond & Platinum Matrimony Packages",
                      Icons.workspace_premium_outlined,
                      const SubscriptionScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "13. Kundali & Astro AI Matcher",
                      "36 Gunas Score & Zodiac Compatibility Calculator",
                      Icons.auto_awesome,
                      const HoroscopeMatchScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "14. Family Photo Sharing Feed",
                      "Share & Like Family & Proposal Photos",
                      Icons.photo_camera_outlined,
                      const SocialFeedScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "15. Verified Success Stories",
                      "Real Married Pakistani Couples & Testimonials",
                      Icons.stars_outlined,
                      const SuccessStoriesScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "16. Wedding & Nikah Services",
                      "Marriage Halls, Photographers, Salons & Catering",
                      Icons.storefront_outlined,
                      const WeddingServicesScreen(),
                    ),
                    _buildScreenTile(
                      context,
                      "17. CNIC Security Center",
                      "Screenshot Protection, Watermarks & Safety",
                      Icons.security,
                      const SecurityCenterScreen(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildScreenTile(BuildContext context, String title, String subtitle,
      IconData icon, Widget targetScreen) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeThemeColor = Theme.of(context).primaryColor;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: activeThemeColor.withValues(alpha: 0.2),
        child: Icon(icon, color: activeThemeColor),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
          fontSize: 15,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          fontStyle: FontStyle.italic,
          color: isDark ? Colors.white54 : Colors.black54,
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 14, color: isDark ? Colors.white54 : Colors.grey),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => targetScreen),
        );
      },
    );
  }
}