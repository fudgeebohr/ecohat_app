class UserProfile {
  final String studentNumber;
  final String role; // 'student' or 'admin'
  int points;

  UserProfile({required this.studentNumber, required this.role, this.points = 0});
}