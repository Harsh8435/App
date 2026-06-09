class UserProfile {
  final String uid, name, email, phone, location, skills, experience, currentCtc, expectedCtc, noticePeriod, resumeUrl, role;
  UserProfile({required this.uid, required this.name, required this.email, required this.phone, required this.location, required this.skills, required this.experience, required this.currentCtc, required this.expectedCtc, required this.noticePeriod, required this.resumeUrl, this.role = 'candidate'});
  Map<String, dynamic> toMap() => {'uid': uid,'name': name,'email': email,'phone': phone,'location': location,'skills': skills,'experience': experience,'currentCtc': currentCtc,'expectedCtc': expectedCtc,'noticePeriod': noticePeriod,'resumeUrl': resumeUrl,'role': role};
}
