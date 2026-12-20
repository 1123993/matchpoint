import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'firebase_firestore_service.dart';

class ProfileDetailsScreen extends StatelessWidget {
  final Map<String, dynamic>? matchData;

  const ProfileDetailsScreen({Key? key, this.matchData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final raw = matchData ?? {};

    final String name = (raw["name"] ?? raw["fullName"] ?? "Fatima Yousafzai").toString();
    final String age = (raw["age"] ?? 24).toString();
    final String height = (raw["height"] ?? "5' 5\"").toString();
    final String profession =
    (raw["profession"] ?? "Lecturer at Peshawar University").toString();
    final String location =
    (raw["location"] ?? raw["personalInfo"] ?? "Peshawar, KPK, Pakistan").toString();
    final String caste = (raw["caste"] ?? "Pashtun").toString();
    final String religion = (raw["religion"] ?? "Islam (Sunni)").toString();
    final String language = (raw["language"] ?? "Pashto").toString();
    final String education =
    (raw["education"] ?? "M.Phil in English Literature").toString();
    final String phone =
    (raw["phone"] ?? raw["phoneNumber"] ?? "+92 301 8765432").toString();
    final String matchScore = raw["matchScore"] != null
        ? "${raw['matchScore']}% Matrimony Score"
        : "96% Matrimony Score";
    final String image = (raw["image"] ??
        raw["profilePicUrl"] ??
        "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80")
        .toString();
    final String proposalId = (raw["id"] ?? "1").toString();

    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 340,
            pinned: true,
            backgroundColor: const Color(0xFF1E102A),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black54, blurRadius: 10)],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: const Color(0xFF2A0826)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFF0F0C20).withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 60,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "$matchScore • Verified Family Profile",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      color: const Color(0xFF1E102A),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildIconDetail(Icons.cake, "$age Yrs"),
                                _buildIconDetail(Icons.height, height),
                                _buildIconDetail(Icons.translate, language),
                              ],
                            ),
                            const Divider(color: Colors.white24, height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildIconDetail(Icons.school, education),
                                _buildIconDetail(Icons.mosque, religion),
                              ],
                            ),
                            const Divider(color: Colors.white24, height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.phone,
                                    color: Colors.greenAccent, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  "Contact: $phone",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 15,
                                    color: Colors.greenAccent,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      title: "About Candidate",
                      icon: Icons.person_outline,
                      content:
                      "$name belongs to $caste ($religion). Profession: $profession. Details / Location: $location.",
                    ),
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      title: "Education & Career Details",
                      icon: Icons.work_outline,
                      contentList: [
                        "Education: $education",
                        "Profession: $profession",
                        "Caste: $caste",
                        "Religion: $religion",
                        "Location / Bio Info: $location",
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      title: "Family Background Details",
                      icon: Icons.family_restroom,
                      contentList: [
                        "Family Origin: $location",
                        "Caste / Community: $caste",
                        "Religion / Sect: $religion",
                        "Family Values: Respectable & Traditional Family",
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      title: "Marriage Expectations",
                      icon: Icons.favorite_border,
                      contentList: [
                        "Preferred Language: $language / Urdu",
                        "Mutual respect, honesty & family compatibility",
                        "Nikah & family-oriented marriage setup",
                      ],
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E102A),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, -3),
            )
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () async {
                  try {
                    await FirebaseFirestoreService.sendInterest(
                      receiverUid: proposalId,
                      message:
                      "Assalamu Alaikum! Sent a marriage proposal interest to $name.",
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            "Marriage Interest sent to $name & Family!"),
                      ),
                    );
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Could not send proposal: $e")),
                    );
                  }
                },
                icon: const Icon(Icons.favorite, color: Color(0xFFFF2A6D)),
                label: const Text(
                  "Send Proposal",
                  style: TextStyle(
                    color: Color(0xFFFF2A6D),
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Color(0xFFFF2A6D), width: 1.5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  backgroundColor: const Color(0xFF0F0C20),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatScreen()),
                  );
                },
                icon: const Icon(Icons.phone, color: Colors.white),
                label: const Text(
                  "Contact Family",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF2A6D),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconDetail(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFFF2A6D), size: 22),
        const SizedBox(height: 4),
        Text(
          label,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            fontSize: 13,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    String? content,
    List<String>? contentList,
  }) {
    return Card(
      color: const Color(0xFF1E102A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFFFF2A6D)),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (content != null)
              Text(
                content,
                style: const TextStyle(
                  color: Colors.white70,
                  height: 1.4,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
            if (contentList != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: contentList.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6.0),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline,
                            size: 16, color: Color(0xFFFF2A6D)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}