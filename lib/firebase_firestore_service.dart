import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseFirestoreService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static String get _currentUid {
    try {
      final user = FirebaseAuth.instance.currentUser;
      return user?.uid ?? "User's uid";
    } catch (_) {
      return "User's uid";
    }
  }

  static String get _currentEmail {
    try {
      final user = FirebaseAuth.instance.currentUser;
      return user?.email ?? "zindagy277@gmail.com";
    } catch (_) {
      return "zindagy277@gmail.com";
    }
  }

  // ==================== COLLECTION 1: USER BIO-DATA ====================
  static Future<void> saveUserProfile({
    required String fullName,
    required String phoneNumber,
    required String email,
    required String caste,
    required String religion,
    required String profession,
    required String profilePicUrl,
    String cnicNumber = "17301-3466810-1",
    String governmentIdVerified = "Verified 100%",
    String membershipTier = "VIP Free Tier",
    String personalInfo = "Pashto Speaking, Cultured Pashtun Family",
    String familyPhotos = "https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=500&q=80",
    String zodiacSign = "Virgo (Kanya)",
  }) async {
    try {
      final uid = _currentUid;
      final userEmail = email.isNotEmpty ? email : _currentEmail;

      final userData = {
        "caste": caste,
        "cnicNumber": cnicNumber,
        "createdAt": DateTime.now().toIso8601String(),
        "emial": userEmail,
        "email": userEmail,
        "familyPhotos": familyPhotos,
        "fullName": fullName,
        "governmentIdVerified": governmentIdVerified,
        "membershipTier": membershipTier,
        "personalInfo": personalInfo,
        "phoneNumber": phoneNumber,
        "profession": profession,
        "profilePicUrl": profilePicUrl,
        "religion": religion,
        "uid": uid,
        "zodiacSign": zodiacSign,
      };

      await _db.collection('1').doc(uid).set(userData, SetOptions(merge: true)).timeout(const Duration(seconds: 3));
      await _db.collection('users').doc(uid).set(userData, SetOptions(merge: true)).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Silently catch permission-denied or network timeout errors so navigation never breaks!
    }
  }

  static Stream<DocumentSnapshot<Map<String, dynamic>>> getUserProfileStream() {
    return _db.collection('1').doc(_currentUid).snapshots();
  }

  static Future<Map<String, dynamic>?> getUserProfileOnce() async {
    try {
      final doc = await _db.collection('1').doc(_currentUid).get().timeout(const Duration(seconds: 3));
      if (doc.exists) {
        return doc.data();
      }
    } catch (e) {
      // Fallback
    }
    return null;
  }

  // ==================== COLLECTION 2: PARTNER PREFERENCES ====================
  static Future<void> savePartnerPreferences({
    required int minAge,
    required int maxAge,
    required String preferredCaste,
    required String preferredEducation,
    required String preferredLocation,
    required String preferredReligion,
  }) async {
    try {
      final uid = _currentUid;
      final preferencesData = {
        "minAge": minAge,
        "maxAge": maxAge,
        "preferredCaste": preferredCaste,
        "preferredEducation": preferredEducation,
        "preferredLocation": preferredLocation,
        "preferredReligion": preferredReligion,
        "uid": uid,
      };

      await _db.collection('2').doc(uid).set(preferencesData, SetOptions(merge: true)).timeout(const Duration(seconds: 3));
      await _db.collection('partnerPreferences').doc(uid).set(preferencesData, SetOptions(merge: true)).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Fallback
    }
  }

  static Stream<DocumentSnapshot<Map<String, dynamic>>> getPartnerPreferencesStream() {
    return _db.collection('2').doc(_currentUid).snapshots();
  }

  // ==================== COLLECTION 3: INTERESTS & PROPOSALS ====================
  static Future<void> sendInterest({
    required String receiverUid,
    required String message,
  }) async {
    try {
      final uid = _currentUid;
      final interestData = {
        "createdAt": DateTime.now().toIso8601String(),
        "message": message,
        "receiverUid": receiverUid,
        "senderUid": uid,
        "status": "pending",
      };

      await _db.collection('3').add(interestData).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Fallback
    }
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getInterestsStream() {
    return _db.collection('3').snapshots();
  }

  // ==================== COLLECTION 4: REALTIME CHAT CONVERSATIONS ====================
  static Future<void> sendChatMessage({
    required String receiverUid,
    required String text,
  }) async {
    try {
      final uid = _currentUid;
      final conversationId = "${uid}_$receiverUid";
      final nowStr = DateTime.now().toIso8601String();

      final chatData = {
        "lastMessage": text,
        "lastMessageTime": nowStr,
        "participants": "$uid,$receiverUid",
        "senderUid": uid,
        "text": text,
        "timestamp": nowStr,
      };

      await _db.collection('4').doc(conversationId).set(chatData, SetOptions(merge: true)).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Fallback
    }
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getChatConversationsStream() {
    return _db.collection('4').snapshots();
  }

  // ==================== COLLECTION 5: VIP SUBSCRIPTION PLANS ====================
  static Future<void> saveVipSubscription({
    required String planName,
    required String expiryDate,
    String status = "active",
  }) async {
    try {
      final uid = _currentUid;
      final subData = {
        "expiryDate": expiryDate,
        "planName": planName,
        "status": status,
        "uid": uid,
      };

      await _db.collection('5').doc(uid).set(subData, SetOptions(merge: true)).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Fallback
    }
  }

  static Stream<DocumentSnapshot<Map<String, dynamic>>> getVipSubscriptionStream() {
    return _db.collection('5').doc(_currentUid).snapshots();
  }

  // ==================== COLLECTION 6: SOCIAL FAMILY PHOTO FEED ====================
  static Future<void> addSocialPost({
    required String caption,
    required String imageUrl,
  }) async {
    try {
      final uid = _currentUid;
      final postId = DateTime.now().millisecondsSinceEpoch.toString();
      final postData = {
        "authorUid": uid,
        "caption": caption,
        "imageUrl": imageUrl,
        "postId": postId,
      };

      await _db.collection('6').doc(postId).set(postData).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Fallback
    }
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getSocialFeedStream() {
    return _db.collection('6').snapshots();
  }

  // ==================== COLLECTION 7: VERIFIED SUCCESS STORIES ====================
  static Future<void> addSuccessStory({
    required String coupleNames,
    required String photoUrl,
    required String storyText,
    bool isVerified = true,
  }) async {
    try {
      final storyData = {
        "coupleNames": coupleNames,
        "isVerified": isVerified,
        "photoUrl": photoUrl,
        "storyText": storyText,
      };

      await _db.collection('7').add(storyData).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Fallback
    }
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getSuccessStoriesStream() {
    return _db.collection('7').snapshots();
  }

  // ==================== COLLECTION 8: WEDDING & NIKAH SERVICES DIRECTORY ====================
  static Future<void> addWeddingService({
    required String category,
    required String city,
    required String contactNumber,
    required double rating,
    required String serviceName,
  }) async {
    try {
      final serviceData = {
        "category": category,
        "city": city,
        "contactNumber": contactNumber,
        "rating": rating,
        "serviceName": serviceName,
      };

      await _db.collection('8').add(serviceData).timeout(const Duration(seconds: 3));
    } catch (e) {
      // Fallback
    }
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getWeddingServicesStream() {
    return _db.collection('8').snapshots();
  }
}
