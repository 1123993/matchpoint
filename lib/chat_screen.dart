import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_firestore_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final Map<String, int> _chatReplyCounters = {};
  final Set<String> _handledInterestIds = {};

  final List<Map<String, dynamic>> _chats = [
    {
      "id": "1",
      "name": "Fatima Yousafzai",
      "phone": "+92 301 8765432",
      "time": "Just Now",
      "unread": 1,
      "online": true,
      "image": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80",
      "messages": [
        {"sender": "candidate", "text": "Assalamu Alaikum! Main Fatima hu. Khush aamdeed!", "time": "10:30 AM"},
        {"sender": "user", "text": "Wa Alaikum Assalam! Kaisi hain aap?", "time": "10:32 AM"},
        {"sender": "candidate", "text": "Alhamdulillah main aur sab ghar wale bilkul theek hain! Jo chahein pucho! 😊", "time": "10:35 AM"},
      ]
    },
    {
      "id": "2",
      "name": "Zainab Durrani",
      "phone": "+92 333 9876543",
      "time": "10:15 AM",
      "unread": 0,
      "online": false,
      "image": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80",
      "messages": [
        {"sender": "candidate", "text": "Assalamu Alaikum! Dr. Zainab here.", "time": "09:30 AM"},
        {"sender": "user", "text": "Wa Alaikum Assalam! Great to talk to you.", "time": "10:15 AM"},
      ]
    },
  ];

  final List<Map<String, dynamic>> _defaultProposals = [
    {
      "id": "default_1",
      "name": "Gul Panra Shinwari",
      "details": "23 yrs, 5' 3\", Pashto speaking, Peshawar, KPK",
      "phone": "+92 312 3456789",
      "time": "10 mins ago",
      "image": "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500&q=80",
      "status": "pending"
    },
    {
      "id": "default_2",
      "name": "Mariam Afridi",
      "details": "24 yrs, 5' 4\", BS Software Engineer, Islamabad",
      "phone": "+92 321 9876543",
      "time": "1 hour ago",
      "image": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=500&q=80",
      "status": "accepted"
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openChatDetail(Map<String, dynamic> chat) {
    final TextEditingController msgController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E102A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final List<Map<String, String>> messages = List<Map<String, String>>.from(chat["messages"]);

            return Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.75,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Header
                    Row(
                      children: [
                        CircleAvatar(backgroundImage: NetworkImage(chat["image"]), radius: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(chat["name"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, fontStyle: FontStyle.italic)),
                              Text("Contact: ${chat['phone']}", style: const TextStyle(color: Colors.greenAccent, fontSize: 12, fontStyle: FontStyle.italic)),
                            ],
                          ),
                        ),
                        IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
                      ],
                    ),
                    const Divider(color: Colors.white24),

                    // Message List
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg = messages[index];
                          final isUser = msg["sender"] == "user";

                          return Align(
                            alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: isUser ? const Color(0xFFFF2A6D) : const Color(0xFF2A0826),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                                children: [
                                  Text(msg["text"]!, style: const TextStyle(color: Colors.white, fontSize: 14, fontStyle: FontStyle.italic)),
                                  const SizedBox(height: 2),
                                  Text(msg["time"]!, style: const TextStyle(color: Colors.white54, fontSize: 10)),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Input Box
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(color: const Color(0xFF0F0C20), borderRadius: BorderRadius.circular(25)),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: msgController,
                              style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
                              decoration: const InputDecoration(
                                hintText: "Type a message...",
                                hintStyle: TextStyle(color: Colors.white54),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 12),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.send, color: Color(0xFFFF2A6D)),
                            onPressed: () async {
                              final text = msgController.text.trim();
                              if (text.isNotEmpty) {
                                setModalState(() {
                                  messages.add({"sender": "user", "text": text, "time": "Now"});
                                });
                                msgController.clear();

                                // Send chat message to Cloud Firestore Collection 4
                                await FirebaseFirestoreService.sendChatMessage(
                                  receiverUid: chat["id"],
                                  text: text,
                                );
                              }
                            },
                          ),
                        ],
                      ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C20),
      appBar: AppBar(
        title: const Text("Interests & Direct Chat (Collection 4)", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
        backgroundColor: const Color(0xFF1E102A),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFFF2A6D),
          labelColor: const Color(0xFFFF2A6D),
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: "Active Chats"),
            Tab(text: "Expressed Interests (Collection 3)"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // TAB 1: ACTIVE CHATS
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _chats.length,
            itemBuilder: (context, index) {
              final chat = _chats[index];
              return Card(
                color: const Color(0xFF1E102A),
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  leading: CircleAvatar(backgroundImage: NetworkImage(chat["image"]), radius: 24),
                  title: Text(chat["name"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                  subtitle: Text("Contact: ${chat['phone']}", style: const TextStyle(color: Colors.greenAccent, fontSize: 12, fontStyle: FontStyle.italic)),
                  trailing: Text(chat["time"], style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  onTap: () => _openChatDetail(chat),
                ),
              );
            },
          ),

          // TAB 2: EXPRESSED INTERESTS STREAM
          StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestoreService.getInterestsStream(),
            builder: (context, snapshot) {
              List<Map<String, dynamic>> proposalsList = List.from(_defaultProposals);

              if (snapshot.hasData && snapshot.data != null && snapshot.data!.docs.isNotEmpty) {
                final docs = snapshot.data!.docs;
                for (var doc in docs) {
                  final data = doc.data();
                  proposalsList.insert(0, {
                    "id": doc.id,
                    "name": "Interest Proposal",
                    "details": data["message"] ?? "Assalamu Alaikum! Interested in your bio-data.",
                    "phone": "+92 300 9876543",
                    "time": "Just Now",
                    "image": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80",
                    "status": data["status"] ?? "pending",
                  });
                }
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: proposalsList.length,
                itemBuilder: (context, index) {
                  final prop = proposalsList[index];
                  return Card(
                    color: const Color(0xFF1E102A),
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      leading: CircleAvatar(backgroundImage: NetworkImage(prop["image"]), radius: 22),
                      title: Text(prop["name"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                      subtitle: Text(prop["details"], style: const TextStyle(color: Colors.white70, fontSize: 12, fontStyle: FontStyle.italic)),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF2A6D)),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Accepted Interest from ${prop['name']}!")));
                        },
                        child: const Text("Accept", style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
