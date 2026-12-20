import 'package:flutter/material.dart';
import 'profile_details_screen.dart';
import 'firebase_firestore_service.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({Key? key}) : super(key: key);

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  final List<Map<String, dynamic>> _proposals = [
    {
      "id": "1",
      "name": "Fatima Yousafzai",
      "age": 24,
      "height": "5' 5\"",
      "education": "M.Phil English Literature",
      "profession": "University Lecturer",
      "location": "Peshawar, KPK",
      "caste": "Pashtun (Yousafzai)",
      "matchScore": 96,
      "image": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80",
      "verified": true,
      "pashtoSpeaking": true,
      "shortlisted": false,
    },
    {
      "id": "2",
      "name": "Zainab Durrani",
      "age": 25,
      "height": "5' 4\"",
      "education": "MBBS Doctor",
      "profession": "Medical Officer",
      "location": "Mardan, KPK",
      "caste": "Pashtun (Durrani)",
      "matchScore": 92,
      "image": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80",
      "verified": true,
      "pashtoSpeaking": true,
      "shortlisted": true,
    },
    {
      "id": "3",
      "name": "Mariam Afridi",
      "age": 23,
      "height": "5' 3\"",
      "education": "BS Software Engineering",
      "profession": "Software Engineer",
      "location": "Islamabad, Pakistan",
      "caste": "Pashtun (Afridi)",
      "matchScore": 88,
      "image": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=500&q=80",
      "verified": true,
      "pashtoSpeaking": true,
      "shortlisted": false,
    },
    {
      "id": "4",
      "name": "Gul Panra Shinwari",
      "age": 22,
      "height": "5' 2\"",
      "education": "M.Sc Mathematics",
      "profession": "College Teacher",
      "location": "Peshawar, KPK",
      "caste": "Pashtun (Shinwari)",
      "matchScore": 85,
      "image": "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500&q=80",
      "verified": true,
      "pashtoSpeaking": true,
      "shortlisted": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final activeThemeColor = Theme.of(context).primaryColor;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _proposals.length,
        itemBuilder: (context, index) {
          final proposal = _proposals[index];
          return _buildProposalCard(context, proposal, activeThemeColor, isDark);
        },
      ),
    );
  }

  Widget _buildProposalCard(BuildContext context, Map<String, dynamic> proposal, Color themeColor, bool isDark) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: themeColor.withValues(alpha: 0.3), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(18.5)),
                  child: Image.network(
                    proposal["image"],
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 220,
                      color: Colors.pink.shade900,
                      child: const Center(child: Icon(Icons.face_3, size: 60, color: Colors.white)),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withValues(alpha: 0.6),
                    child: IconButton(
                      icon: Icon(
                        proposal["shortlisted"] ? Icons.favorite : Icons.favorite_border,
                        color: themeColor,
                      ),
                      onPressed: () {
                        setState(() {
                          proposal["shortlisted"] = !proposal["shortlisted"];
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(proposal["shortlisted"] ? "Shortlisted ${proposal['name']}!" : "Removed from Shortlist."),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: themeColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "⭐ ${proposal['matchScore']}% Astro Match",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${proposal['name']}, ${proposal['age']}",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: isDark ? Colors.white : Colors.black87),
                      ),
                      if (proposal["verified"])
                        const Row(
                          children: [
                            Icon(Icons.verified, color: Colors.greenAccent, size: 18),
                            SizedBox(width: 4),
                            Text("CNIC Verified", style: TextStyle(color: Colors.greenAccent, fontSize: 11, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "${proposal['profession']} • ${proposal['education']}",
                    style: TextStyle(color: isDark ? Colors.white70 : Colors.black87, fontSize: 13, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${proposal['caste']} • ${proposal['location']}",
                    style: TextStyle(color: isDark ? Colors.white54 : Colors.grey.shade700, fontSize: 12, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                          icon: const Icon(Icons.favorite, color: Colors.white, size: 18),
                          label: const Text("Express Interest", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                          onPressed: () async {
                            await FirebaseFirestoreService.sendInterest(
                              receiverUid: proposal["id"],
                              message: "Assalamu Alaikum! Interested in your bio-data proposal.",
                            );
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Expressed Interest to ${proposal['name']}! Saved to Cloud Firestore Collection '3'.")),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: themeColor),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        ),
                        child: Text("Full Bio-Data", style: TextStyle(color: themeColor, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileDetailsScreen()));
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
