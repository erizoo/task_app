/// User model representing authenticated user data.
class UserModel {
  /// Creates a [UserModel] instance.
  const UserModel({
    required this.id,
    required this.username,
    required this.email,
  });

  /// User unique identifier.
  final String id;

  /// User's login username.
  final String username;

  /// User's email address.
  final String email;

  /// Creates a [UserModel] from JSON data.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
    );
  }

  /// Converts this [UserModel] to JSON format.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
    };
  }

  /// Creates a copy of this [UserModel] with the given fields replaced.
  UserModel copyWith({
    String? id,
    String? username,
    String? email,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          username == other.username &&
          email == other.email;

  @override
  int get hashCode => Object.hash(id, username, email);

  @override
  String toString() =>
      'UserModel(id: $id, username: $username, email: $email)';
}

