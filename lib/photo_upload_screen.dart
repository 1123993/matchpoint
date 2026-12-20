import 'package:flutter/material.dart';
import 'firebase_firestore_service.dart';
import 'partner_preferences_screen.dart';

class PhotoUploadScreen extends StatefulWidget {
  const PhotoUploadScreen({Key? key}) : super(key: key);

  @override
  State<PhotoUploadScreen> createState() => _PhotoUploadScreenState();
}

class _PhotoUploadScreenState extends State<PhotoUploadScreen> {
  String _selectedPhotoUrl = "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80";
  final TextEditingController photoUrlController = TextEditingController();

  final List<Map<String, String>> _samplePhotos = [
    {"title": "🌸 Cute Pashtun Bride", "url": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80"},
    {"title": "👑 Princess Hijabi Bride", "url": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80"},
    {"title": "🤵 Handsome Pashtun Groom", "url": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80"},
    {"title": "💼 Smart Khan Engineer", "url": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=500&q=80"},
  ];

  @override
  void dispose() {
    photoUrlController.dispose();
    super.dispose();
  }

  Future<void> _savePhotoAndNext() async {
    final urlToSave = photoUrlController.text.trim().isNotEmpty
        ? photoUrlController.text.trim()
        : _selectedPhotoUrl;

    // Write photo URL to Cloud Firestore Collection 1
    await FirebaseFirestoreService.saveUserProfile(
      fullName: "Fatima Yousafzai",
      phoneNumber: "+92 301 8765432",
      email: "fatima@gmail.com",
      caste: "Pashtun",
      religion: "Islam (Sunni)",
      profession: "Lecturer",
      profilePicUrl: urlToSave,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Photo saved to Cloud Firestore Collection '1'!")),
    );

    Navigator.push(context, MaterialPageRoute(builder: (context) => const PartnerPreferencesScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20),
      appBar: AppBar(
        title: const Text("Upload Bio-Data Photo", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Bar
            Row(
              children: [
                Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                const SizedBox(width: 6),
                Expanded(child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFFF2A6D), borderRadius: BorderRadius.circular(3)))),
                const SizedBox(width: 6),
                Expanded(child: Container(height: 6, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3)))),
                const SizedBox(width: 6),
                Expanded(child: Container(height: 6, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3)))),
              ],
            ),
            const SizedBox(height: 8),
            const Text("Step 2 of 4: Profile Picture & Gallery • Firestore Synced ✓", style: TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500)),
            const SizedBox(height: 24),

            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 65,
                    backgroundColor: const Color(0xFFFF2A6D),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: Image.network(
                        _selectedPhotoUrl,
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.pink.shade900,
                          child: const Icon(Icons.person, size: 60, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.camera_alt, color: Color(0xFFFF2A6D), size: 22),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text("Choose Sample Photo or Paste URL:", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _samplePhotos.map((photo) {
                final isSelected = _selectedPhotoUrl == photo["url"];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPhotoUrl = photo["url"]!;
                      photoUrlController.text = photo["url"]!;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFFF2A6D) : const Color(0xFF1E102A),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: isSelected ? const Color(0xFFFF2A6D) : Colors.white24),
                    ),
                    child: Text(photo["title"]!, style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 13)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: photoUrlController,
              style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
              decoration: InputDecoration(
                labelText: "Photo URL",
                hintText: "https://...",
                labelStyle: const TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                prefixIcon: const Icon(Icons.link, color: Color(0xFFFF2A6D)),
                filled: true,
                fillColor: const Color(0xFF1E102A),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onChanged: (val) {
                if (val.trim().isNotEmpty) {
                  setState(() {
                    _selectedPhotoUrl = val.trim();
                  });
                }
              },
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _savePhotoAndNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF2A6D),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 3,
                ),
                child: const Text("Save Photo to Collection 1 & Continue →", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
