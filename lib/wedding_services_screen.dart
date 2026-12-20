import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_firestore_service.dart';

class WeddingServicesScreen extends StatefulWidget {
  const WeddingServicesScreen({super.key});

  @override
  State<WeddingServicesScreen> createState() => _WeddingServicesScreenState();
}

class _WeddingServicesScreenState extends State<WeddingServicesScreen> {
  String _selectedCategory = "All";

  final List<Map<String, dynamic>> _vendors = [
    {
      "serviceName": "Peshawar Royal Marquee & Banquet Palace",
      "category": "Marriage Halls",
      "city": "University Town, Peshawar",
      "contactNumber": "+92 301 9876543",
      "rating": 4.9,
      "priceRange": "PKR 150,000 / event",
      "photoUrl": "https://images.unsplash.com/photo-1519167758481-83f550bb49b3?w=600&q=80",
    },
    {
      "serviceName": "Islamabad Grand Imperial Wedding Hall",
      "category": "Marriage Halls",
      "city": "Club Road, Islamabad",
      "contactNumber": "+92 300 5554321",
      "rating": 5.0,
      "priceRange": "PKR 250,000 / event",
      "photoUrl": "https://images.unsplash.com/photo-1545232979-fbf34fc3090b?w=600&q=80",
    },
    {
      "serviceName": "Khyber Royal Bridal & Sherwani Couture",
      "category": "Bridal Wear",
      "city": "Saddar, Peshawar",
      "contactNumber": "+92 333 8765432",
      "rating": 4.9,
      "priceRange": "PKR 85,000 - 350,000",
      "photoUrl": "https://images.unsplash.com/photo-1594552072238-b8a33785b261?w=600&q=80",
    },
    {
      "serviceName": "Islamabad Velvet Couture Bridal Boutique",
      "category": "Bridal Wear",
      "city": "F-7 Markaz, Islamabad",
      "contactNumber": "+92 321 4443322",
      "rating": 4.8,
      "priceRange": "PKR 120,000 - 500,000",
      "photoUrl": "https://images.unsplash.com/photo-1546804784-896d0dca3814?w=600&q=80",
    },
    {
      "serviceName": "Peshawar Wedding Studios & Cinema",
      "category": "Photographers",
      "city": "Hayatabad, Peshawar",
      "contactNumber": "+92 345 7654321",
      "rating": 4.9,
      "priceRange": "PKR 60,000 / day",
      "photoUrl": "https://images.unsplash.com/photo-1537633552985-df8429e8048b?w=600&q=80",
    },
    {
      "serviceName": "Mardan Heritage Banquet & Catering Services",
      "category": "Catering",
      "city": "Bank Road, Mardan",
      "contactNumber": "+92 302 1122334",
      "rating": 4.8,
      "priceRange": "PKR 1,200 / dish",
      "photoUrl": "https://images.unsplash.com/photo-1555244162-803834f70033?w=600&q=80",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final activeThemeColor = Theme.of(context).primaryColor;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("Nikah & Wedding Services (Collection 8)", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white)),
        backgroundColor: isDark ? const Color(0xFF1E102A) : Colors.white,
        elevation: 0.5,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestoreService.getWeddingServicesStream(),
        builder: (context, snapshot) {
          List<Map<String, dynamic>> vendorsList = List.from(_vendors);

          if (snapshot.hasData && snapshot.data != null && snapshot.data!.docs.isNotEmpty) {
            final docs = snapshot.data!.docs;
            for (var doc in docs) {
              final data = doc.data();
              vendorsList.insert(0, {
                "serviceName": data["serviceName"] ?? "Pakistani Event Vendor",
                "category": data["category"] ?? "Marriage Halls",
                "city": data["city"] ?? "Peshawar, KPK",
                "contactNumber": data["contactNumber"] ?? "+92 300 1234567",
                "rating": (data["rating"] as num?)?.toDouble() ?? 4.8,
                "priceRange": "PKR 100,000+",
                "photoUrl": data["photoUrl"] ?? "https://images.unsplash.com/photo-1519167758481-83f550bb49b3?w=600&q=80",
              });
            }
          }

          final filteredList = _selectedCategory == "All"
              ? vendorsList
              : vendorsList.where((v) => v["category"] == _selectedCategory).toList();

          return Column(
            children: [
              // Category Filter Pills
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: ["All", "Marriage Halls", "Bridal Wear", "Photographers", "Catering", "Salons"].map((cat) {
                    final isSelected = _selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(cat, style: TextStyle(color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                        selected: isSelected,
                        selectedColor: activeThemeColor,
                        backgroundColor: isDark ? const Color(0xFF1E102A) : Colors.white,
                        onSelected: (_) => setState(() => _selectedCategory = cat),
                      ),
                    );
                  }).toList(),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final vendor = filteredList[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 18),
                      elevation: 3,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: activeThemeColor.withValues(alpha: 0.3), width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Wedding Hall / Bridal Wear Picture
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(18.5)),
                              child: Stack(
                                children: [
                                  Image.network(
                                    vendor["photoUrl"],
                                    height: 190,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      height: 190,
                                      color: Colors.pink.shade900,
                                      child: const Center(child: Icon(Icons.storefront, size: 60, color: Colors.white)),
                                    ),
                                  ),
                                  Positioned(
                                    top: 12,
                                    left: 12,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: activeThemeColor,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        vendor["category"],
                                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, fontStyle: FontStyle.italic),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 12,
                                    right: 12,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(alpha: 0.7),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.star, color: Colors.amber, size: 16),
                                          const SizedBox(width: 4),
                                          Text("${vendor['rating']}", style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 13)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    vendor["serviceName"],
                                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: isDark ? Colors.white : Colors.black87),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                                      const SizedBox(width: 4),
                                      Text(vendor["city"], style: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontSize: 13, fontStyle: FontStyle.italic)),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        vendor["priceRange"],
                                        style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 14, fontStyle: FontStyle.italic),
                                      ),
                                      Text(
                                        "Contact: ${vendor['contactNumber']}",
                                        style: TextStyle(color: activeThemeColor, fontWeight: FontWeight.bold, fontSize: 13, fontStyle: FontStyle.italic),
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
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: activeThemeColor,
        icon: const Icon(Icons.add_business, color: Colors.white),
        label: const Text("Add Vendor to Collection 8", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
        onPressed: () => _openAddVendorDialog(context),
      ),
    );
  }

  void _openAddVendorDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final cityCtrl = TextEditingController(text: "Peshawar, KPK");

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF1E102A),
        title: const Text("Add Vendor to Collection 8", style: TextStyle(color: Colors.white, fontStyle: FontStyle.italic)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
              decoration: const InputDecoration(labelText: "Service / Vendor Name", labelStyle: TextStyle(color: Colors.white70)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
              decoration: const InputDecoration(labelText: "Contact Number (+92)", labelStyle: TextStyle(color: Colors.white70)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: cityCtrl,
              style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
              decoration: const InputDecoration(labelText: "City & Area", labelStyle: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text("Cancel", style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF2A6D)),
            onPressed: () async {
              if (nameCtrl.text.trim().isNotEmpty) {
                final navigator = Navigator.of(dialogContext);
                final messenger = ScaffoldMessenger.of(context);
                await FirebaseFirestoreService.addWeddingService(
                  category: "Marriage Halls",
                  city: cityCtrl.text.trim(),
                  contactNumber: phoneCtrl.text.trim().isEmpty ? "+92 300 1234567" : phoneCtrl.text.trim(),
                  rating: 5.0,
                  serviceName: nameCtrl.text.trim(),
                );
                navigator.pop();
                messenger.showSnackBar(const SnackBar(content: Text("Vendor saved to Cloud Firestore Collection '8'!")));
              }
            },
            child: const Text("Save Vendor", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
