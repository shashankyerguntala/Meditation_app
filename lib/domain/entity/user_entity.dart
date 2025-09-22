class UserEntity {
  final String uid;
  final String name;
  final String email;
  final String hasSeenWelcome;


  UserEntity(this.hasSeenWelcome, {required this.uid, required this.name, required this.email});
}
