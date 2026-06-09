import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _db = FirebaseFirestore.instance;
  static Stream<User?> get authState => _auth.authStateChanges();
  static User? get user => _auth.currentUser;

  static Future<void> register(String name, String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await cred.user!.updateDisplayName(name);
    await _db.collection('users').doc(cred.user!.uid).set({
      'uid': cred.user!.uid, 'name': name, 'email': email, 'role': 'candidate', 'createdAt': FieldValue.serverTimestamp(),
      'phone': '', 'location': '', 'skills': '', 'experience': '', 'currentCtc': '', 'expectedCtc': '', 'noticePeriod': '', 'resumeUrl': ''
    });
  }

  static Future<void> login(String email, String password) => _auth.signInWithEmailAndPassword(email: email, password: password);
  static Future<void> logout() => _auth.signOut();
  static Future<String> getCurrentUserRole() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return 'candidate';
    final doc = await _db.collection('users').doc(uid).get();
    return doc.data()?['role'] ?? 'candidate';
  }
}
