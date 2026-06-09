import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/job_model.dart';
import 'auth_service.dart';

class FirestoreService {
  static final db = FirebaseFirestore.instance;

  static Stream<List<JobModel>> jobs({String search = ''}) => db.collection('jobs').where('status', isEqualTo: 'Active').orderBy('postedAt', descending: true).snapshots().map((s) {
    final jobs = s.docs.map((d) => JobModel.fromDoc(d)).toList();
    if (search.trim().isEmpty) return jobs;
    final q = search.toLowerCase();
    return jobs.where((j) => '${j.title} ${j.location} ${j.department} ${j.skills}'.toLowerCase().contains(q)).toList();
  });

  static Stream<List<JobModel>> allJobsAdmin() => db.collection('jobs').orderBy('postedAt', descending: true).snapshots().map((s) => s.docs.map((d) => JobModel.fromDoc(d)).toList());
  static Future<void> saveJob(JobModel job) => db.collection('jobs').doc(job.id.isEmpty ? null : job.id).set(job.toMap(), SetOptions(merge: true));
  static Future<void> closeJob(String id) => db.collection('jobs').doc(id).update({'status': 'Closed'});

  static Future<String> uploadResume(File file) async {
    final uid = AuthService.user!.uid;
    final ref = FirebaseStorage.instance.ref('resumes/$uid/${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}');
    await ref.putFile(file);
    return ref.getDownloadURL();
  }

  static Future<void> updateProfile(Map<String, dynamic> data) async => db.collection('users').doc(AuthService.user!.uid).set(data, SetOptions(merge: true));

  static Future<void> applyToJob(JobModel job) async {
    final uid = AuthService.user!.uid;
    final userDoc = await db.collection('users').doc(uid).get();
    await db.collection('applications').add({
      'jobId': job.id, 'jobTitle': job.title, 'candidateId': uid, 'candidate': userDoc.data(),
      'status': 'New', 'appliedAt': FieldValue.serverTimestamp(), 'jobLocation': job.location,
    });
  }

  static Stream<QuerySnapshot> myApplications() => db.collection('applications').where('candidateId', isEqualTo: AuthService.user!.uid).snapshots();
  static Stream<QuerySnapshot> applications() => db.collection('applications').orderBy('appliedAt', descending: true).snapshots();
  static Future<void> updateApplicationStatus(String id, String status) => db.collection('applications').doc(id).update({'status': status});
}
