import 'package:cloud_firestore/cloud_firestore.dart';

class JobModel {
  final String id, title, location, department, experience, jobType, salary, description, skills, qualification, status;
  final bool featured;
  final DateTime postedAt;

  JobModel({required this.id, required this.title, required this.location, required this.department, required this.experience, required this.jobType, required this.salary, required this.description, required this.skills, required this.qualification, required this.status, required this.featured, required this.postedAt});

  factory JobModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return JobModel(
      id: doc.id,
      title: d['title'] ?? '',
      location: d['location'] ?? '',
      department: d['department'] ?? '',
      experience: d['experience'] ?? '',
      jobType: d['jobType'] ?? '',
      salary: d['salary'] ?? '',
      description: d['description'] ?? '',
      skills: d['skills'] ?? '',
      qualification: d['qualification'] ?? '',
      status: d['status'] ?? 'Active',
      featured: d['featured'] ?? false,
      postedAt: (d['postedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title, 'location': location, 'department': department, 'experience': experience,
    'jobType': jobType, 'salary': salary, 'description': description, 'skills': skills,
    'qualification': qualification, 'status': status, 'featured': featured, 'postedAt': Timestamp.fromDate(postedAt),
  };
}
