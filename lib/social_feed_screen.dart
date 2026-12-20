import 'package:flutter/material.dart';

class SocialFeedScreen extends StatefulWidget {
  const SocialFeedScreen({Key? key}) : super(key: key);

  @override
  State<SocialFeedScreen> createState() => _SocialFeedScreenState();
}

class _SocialFeedScreenState extends State<SocialFeedScreen> {
  final TextEditingController _postTextController = TextEditingController();

  final List<Map<String, dynamic>> _posts = [
    {
      "id": "1",
      "author": "Fatima Yousafzai",
      "location": "Peshawar, KPK",
      "avatar": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80",
      "time": "2 hours ago",
      "caption": "Alhamdulillah, updated my official matrimony bio-data photos with family in Peshawar! 🌸✨",
      "image": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80",
      "likes": 24,
      "isLiked": false,
      "comments": ["MashAllah!", "Beautiful picture!"],
    },
    {
      "id": "2",
      "author": "Zarak Khan Khattak",
      "location": "Islamabad, Pakistan",
      "avatar": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80",
      "time": "5 hours ago",
      "caption": "Family gathering for proposal discussions in Islamabad. Seeking prayers for a blessed life partner. 🤲",
      "image": "https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=500&q=80",
      "likes": 42,
      "isLiked": true,
      "comments": ["May Allah bless you!", "Ameen."],
    },
    {
      "id": "3",
      "author": "Zainab Durrani",
      "location": "Mardan, KPK",
      "avatar": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80",
      "time": "Yesterday",
      "caption": "Sharing some pictures from our family estate in Mardan KPK. Family values and traditions come first! 🌹",
      "image": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=500&q=80",
      "likes": 38,
      "isLiked": false,
      "comments": ["MashAllah, stay blessed!"],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20), // Dark Obsidian
      appBar: AppBar(
        title: const Text("Family Photo Feed", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Create Post Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E102A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFFF2A6D).withValues(alpha: 0.3)),
                boxShadow: const [
                  BoxShadow(color: Color(0x33FF2A6D), blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage("https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80"),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _postTextController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: "Share a family photo or proposal update...",
                            hintStyle: TextStyle(color: Colors.white54, fontSize: 13),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white24, height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.add_a_photo, color: Color(0xFFFF2A6D)),
                            tooltip: "Attach Photo",
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Selected photo from family gallery!")));
                            },
                          ),
                          const Text("Add Photo", style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF2A6D)),
                        icon: const Icon(Icons.send, size: 16, color: Colors.white),
                        label: const Text("Post Photo", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        onPressed: () {
                          final text = _postTextController.text.trim();
                          if (text.isNotEmpty) {
                            setState(() {
                              _posts.insert(0, {
                                "id": DateTime.now().millisecondsSinceEpoch.toString(),
                                "author": "Zarak Khan Khattak",
                                "location": "Peshawar, KPK",
                                "avatar": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&q=80",
                                "time": "Just Now",
                                "caption": text,
                                "image": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80",
                                "likes": 1,
                                "isLiked": true,
                                "comments": [],
                              });
                              _postTextController.clear();
                            });
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Photo post shared successfully!")));
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text("Community Family Posts & Updates:", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Post Cards
            Column(
              children: List.generate(_posts.length, (index) {
                final post = _posts[index];
                return _buildPostCard(post, index);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostCard(Map<String, dynamic> post, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E102A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(post["avatar"]),
            ),
            title: Text(post["author"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
            subtitle: Text("${post['location']} • ${post['time']}", style: const TextStyle(color: Colors.white54, fontSize: 12)),
            trailing: const Icon(Icons.more_vert, color: Colors.white54),
          ),

          // Caption
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            child: Text(post["caption"], style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.3)),
          ),
          const SizedBox(height: 10),

          // Image
          ClipRRect(
            child: Image.network(
              post["image"],
              width: double.infinity,
              height: 240,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: const Color(0xFF2A0826),
                child: Center(child: Icon(Icons.image, color: Colors.pink.shade100, size: 50)),
              ),
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        post["isLiked"] ? Icons.favorite : Icons.favorite_border,
                        color: post["isLiked"] ? const Color(0xFFFF2A6D) : Colors.white70,
                      ),
                      onPressed: () {
                        setState(() {
                          post["isLiked"] = !post["isLiked"];
                          post["likes"] += post["isLiked"] ? 1 : -1;
                        });
                      },
                    ),
                    Text("${post['likes']} Likes", style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.chat_bubble_outline, color: Colors.white70),
                      onPressed: () {
                        _showCommentDialog(context, post);
                      },
                    ),
                    Text("${(post['comments'] as List).length} Comments", style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.share_outlined, color: Colors.white70),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Post link copied to share!")));
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCommentDialog(BuildContext context, Map<String, dynamic> post) {
    final commentCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E102A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, modalSetState) {
            final List comments = post["comments"];

            return Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                padding: const EdgeInsets.all(20),
                height: MediaQuery.of(context).size.height * 0.6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Comments on ${post['author']}'s post", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
                      ],
                    ),
                    const Divider(color: Colors.white24),

                    Expanded(
                      child: comments.isEmpty
                          ? const Center(child: Text("No comments yet. Be the first!", style: TextStyle(color: Colors.white54)))
                          : ListView.builder(
                              itemCount: comments.length,
                              itemBuilder: (context, idx) {
                                return ListTile(
                                  leading: const CircleAvatar(radius: 14, backgroundColor: Color(0xFFFF2A6D), child: Icon(Icons.person, size: 16, color: Colors.white)),
                                  title: Text(comments[idx], style: const TextStyle(color: Colors.white, fontSize: 14)),
                                );
                              },
                            ),
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: commentCtrl,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: "Write a respectful comment...",
                              hintStyle: const TextStyle(color: Colors.white54, fontSize: 13),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.send, color: Color(0xFFFF2A6D)),
                          onPressed: () {
                            if (commentCtrl.text.trim().isNotEmpty) {
                              setState(() {
                                comments.add(commentCtrl.text.trim());
                              });
                              modalSetState(() {});
                              commentCtrl.clear();
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
