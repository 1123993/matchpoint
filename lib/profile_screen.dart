import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_firestore_service.dart';
import 'subscription_screen.dart';
import 'verification_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nameController = TextEditingController(text: "Zarak Khan Khattak");
  final TextEditingController phoneController = TextEditingController(text: "+92 346 6810097");
  final TextEditingController emailController = TextEditingController(text: "zindagy277@gmail.com");
  final TextEditingController casteController = TextEditingController(text: "Pashtun (Khattak / Yousafzai)");
  final TextEditingController religionController = TextEditingController(text: "Islam (Sunni)");
  final TextEditingController professionController = TextEditingController(text: "Software Engineer");
  final TextEditingController cityController = TextEditingController(text: "Peshawar, KPK");

  String _profilePicUrl = "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80";
  bool _hidePhoneFromFreeUsers = true;
  bool _lockPhotoForUnverified = true;

  final List<Map<String, String>> _cuteGirlDps = [
    {"name": "🌸 Cute Pashtun Bride", "url": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80"},
    {"name": "👑 Princess Hijabi Bride", "url": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80"},
    {"name": "🌹 Elegant Pashtun Girl", "url": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=500&q=80"},
    {"name": "🌺 Cute Mardan Girl", "url": "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500&q=80"},
  ];

  final List<Map<String, String>> _cuteBoyDps = [
    {"name": "🤵 Handsome Pashtun Groom", "url": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80"},
    {"name": "💼 Smart Khan Engineer", "url": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=500&q=80"},
    {"name": "🎓 Handsome Lecturer", "url": "https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?w=500&q=80"},
  ];

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    casteController.dispose();
    religionController.dispose();
    professionController.dispose();
    cityController.dispose();
    super.dispose();
  }

  Future<void> _saveBioData() async {
    await FirebaseFirestoreService.saveUserProfile(
      fullName: nameController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      email: emailController.text.trim(),
      caste: casteController.text.trim(),
      religion: religionController.text.trim(),
      profession: professionController.text.trim(),
      profilePicUrl: _profilePicUrl,
      personalInfo: "Location: ${cityController.text.trim()}",
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Bio-Data updated in Cloud Firestore Collection '1'!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeThemeColor = Theme.of(context).primaryColor;

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestoreService.getUserProfileStream(),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null && snapshot.data!.exists) {
          final data = snapshot.data!.data()!;
          if (data["fullName"] != null && data["fullName"].toString().isNotEmpty) {
            nameController.text = data["fullName"];
          }
          if (data["email"] != null && data["email"].toString().isNotEmpty) {
            emailController.text = data["email"];
          }
          if (data["phoneNumber"] != null && data["phoneNumber"].toString().isNotEmpty) {
            phoneController.text = data["phoneNumber"];
          }
          if (data["caste"] != null && data["caste"].toString().isNotEmpty) {
            casteController.text = data["caste"];
          }
          if (data["profilePicUrl"] != null && data["profilePicUrl"].toString().isNotEmpty) {
            _profilePicUrl = data["profilePicUrl"];
          }
        }

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: const Text("My Matrimony Bio-Data (Collection 1)", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
            backgroundColor: isDark ? const Color(0xFF1E102A) : Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Header Profile Card
                Card(
                  color: isDark ? const Color(0xFF1E102A) : Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 55,
                              backgroundColor: activeThemeColor,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.network(
                                  _profilePicUrl,
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    color: Colors.pink.shade900,
                                    child: const Icon(Icons.person, size: 50, color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle),
                              child: const Icon(Icons.verified, color: Colors.black, size: 18),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        Text(nameController.text, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: isDark ? Colors.white : Colors.black87)),
                        const SizedBox(height: 4),
                        Text("${casteController.text} • ${cityController.text}", style: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontSize: 13, fontStyle: FontStyle.italic)),
                        const SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(backgroundColor: activeThemeColor),
                              icon: const Icon(Icons.verified_user, color: Colors.white, size: 16),
                              label: const Text("Verified 100%", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => const VerificationScreen()));
                              },
                            ),
                            const SizedBox(width: 10),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(side: BorderSide(color: activeThemeColor)),
                              icon: const Icon(Icons.workspace_premium, color: Colors.amber, size: 16),
                              label: const Text("VIP Member", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 12)),
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => const SubscriptionScreen()));
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Select Avatar DP
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Select Cute Avatar Photo:", style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 16)),
                ),
                const SizedBox(height: 10),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [..._cuteGirlDps, ..._cuteBoyDps].map((dp) {
                      final isSelected = _profilePicUrl == dp["url"];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _profilePicUrl = dp["url"]!;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: isSelected ? activeThemeColor : Colors.transparent, width: 3),
                          ),
                          child: CircleAvatar(backgroundImage: NetworkImage(dp["url"]!), radius: 28),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 24),

                // Form Fields
                TextField(
                  controller: nameController,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic),
                  decoration: const InputDecoration(labelText: "Full Name", prefixIcon: Icon(Icons.person, color: Color(0xFFFF2A6D))),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: emailController,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic),
                  decoration: const InputDecoration(labelText: "Email Address", prefixIcon: Icon(Icons.email, color: Color(0xFFFF2A6D))),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: phoneController,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic),
                  decoration: const InputDecoration(labelText: "Phone Number (+92)", prefixIcon: Icon(Icons.phone, color: Color(0xFFFF2A6D))),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: casteController,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic),
                  decoration: const InputDecoration(labelText: "Caste / Tribe", prefixIcon: Icon(Icons.groups, color: Color(0xFFFF2A6D))),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: cityController,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic),
                  decoration: const InputDecoration(labelText: "City & Location", prefixIcon: Icon(Icons.location_city, color: Color(0xFFFF2A6D))),
                ),
                const SizedBox(height: 20),

                // Privacy Settings Switches
                Card(
                  color: isDark ? const Color(0xFF1E102A) : Colors.white,
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: Text("Hide Phone Number from Free Users", style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic, fontSize: 14)),
                        value: _hidePhoneFromFreeUsers,
                        activeThumbColor: activeThemeColor,
                        onChanged: (val) => setState(() => _hidePhoneFromFreeUsers = val),
                      ),
                      SwitchListTile(
                        title: Text("Lock Photo for Unverified Profiles", style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontStyle: FontStyle.italic, fontSize: 14)),
                        value: _lockPhotoForUnverified,
                        activeThumbColor: activeThemeColor,
                        onChanged: (val) => setState(() => _lockPhotoForUnverified = val),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: activeThemeColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: _saveBioData,
                    child: const Text("Save Bio-Data to Cloud Firestore →", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
