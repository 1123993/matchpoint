import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_firestore_service.dart';

class SuccessStoriesScreen extends StatefulWidget {
  const SuccessStoriesScreen({Key? key}) : super(key: key);

  @override
  State<SuccessStoriesScreen> createState() => _SuccessStoriesScreenState();
}

class _SuccessStoriesScreenState extends State<SuccessStoriesScreen> {
  final List<Map<String, dynamic>> _fallbackStories = [
    {
      "coupleNames": "Zarak Khan & Fatima Yousafzai",
      "photoUrl": "https://images.unsplash.com/photo-1511285560929-80b456fea0bc?w=500&q=80",
      "storyText": "Hum ne Match Point Matrimony ke zariye rishta tay kiya. Dono Pashtun families Peshawar aur Mardan se hain. Nikah Mubarak 2024!",
      "isVerified": true,
    },
    {
      "coupleNames": "Bilal Shinwari & Mariam Afridi",
      "photoUrl": "https://images.unsplash.com/photo-1519741497674-611481863552?w=500&q=80",
      "storyText": "Match Point ke Verified CNIC Badge ne hamari family ko 100% confidence diya. Boht khubsurat experience raha!",
      "isVerified": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20),
      appBar: AppBar(
        title: const Text("Verified Success Stories (Collection 7)", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F0C20), Color(0xFF1E102A), Color(0xFF2A0826)],
          ),
        ),
        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestoreService.getSuccessStoriesStream(),
          builder: (context, snapshot) {
            List<Map<String, dynamic>> stories = List.from(_fallbackStories);

            if (snapshot.hasData && snapshot.data != null && snapshot.data!.docs.isNotEmpty) {
              final docs = snapshot.data!.docs;
              for (var doc in docs) {
                final data = doc.data();
                stories.insert(0, {
                  "coupleNames": data["coupleNames"] ?? "Happy Married Couple",
                  "photoUrl": data["photoUrl"] ?? "https://images.unsplash.com/photo-1511285560929-80b456fea0bc?w=500&q=80",
                  "storyText": data["storyText"] ?? "Married via Match Point Matrimony!",
                  "isVerified": data["isVerified"] ?? true,
                });
              }
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: stories.length,
              itemBuilder: (context, index) {
                final story = stories[index];
                return Card(
                  color: const Color(0xFF1E102A),
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            story["photoUrl"],
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              height: 180,
                              color: Colors.pink.shade900,
                              child: const Center(child: Icon(Icons.favorite, size: 50, color: Colors.white)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text(story["coupleNames"], style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                            const SizedBox(width: 8),
                            if (story["isVerified"])
                              const Icon(Icons.verified, color: Colors.greenAccent, size: 18),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(story["storyText"], style: const TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic)),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFFF2A6D),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Share Your Success Story", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
        onPressed: () => _openAddStoryDialog(context),
      ),
    );
  }

  void _openAddStoryDialog(BuildContext context) {
    final namesController = TextEditingController();
    final storyController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF1E102A),
        title: const Text("Add Success Story to Collection 7", style: TextStyle(color: Colors.white, fontStyle: FontStyle.italic)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namesController,
              style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
              decoration: const InputDecoration(labelText: "Couple Names (e.g. Zarak & Fatima)", labelStyle: TextStyle(color: Colors.white70)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: storyController,
              style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
              decoration: const InputDecoration(labelText: "Marriage Experience / Story", labelStyle: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text("Cancel", style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF2A6D)),
            onPressed: () async {
              if (namesController.text.trim().isNotEmpty && storyController.text.trim().isNotEmpty) {
                final navigator = Navigator.of(dialogContext);
                final messenger = ScaffoldMessenger.of(context);
                await FirebaseFirestoreService.addSuccessStory(
                  coupleNames: namesController.text.trim(),
                  photoUrl: "https://images.unsplash.com/photo-1511285560929-80b456fea0bc?w=500&q=80",
                  storyText: storyController.text.trim(),
                  isVerified: true,
                );
                navigator.pop();
                messenger.showSnackBar(const SnackBar(content: Text("Story saved to Cloud Firestore Collection '7'!")));
              }
            },
            child: const Text("Post Story", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
