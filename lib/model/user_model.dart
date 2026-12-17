import '../core/constant/enum/user_role_enum.dart';
import '../core/model/base_firebase_model.dart';

class UserModel implements BaseFirestoreModel {
  @override
  final String uid;
  final String name;
  final UserRole role; 
  final String email;
  final bool isActive;
  final String? profileImageUrl;

  UserModel({
    required this.uid,
    required this.name,
    required this.role,
    required this.email,
    required this.isActive,
    this.profileImageUrl,
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String docId) {
    return UserModel(
      uid: docId,
      name: data['name'] ?? '',
      role: UserRole.fromString(data['role']), 
      email: data['email'] ?? '',
      isActive: data['isActive'] ?? true,
      profileImageUrl: data['profileImageUrl'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'role': role.nameValue, 
      'email': email,
      'isActive': isActive,
      'profileImageUrl': profileImageUrl,
    };
  }

  UserModel copyWith({
    String? uid,
    String? name,
    UserRole? role, // Enum tipinde
    String? email,
    bool? isActive,
    String? profileImageUrl,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      role: role ?? this.role,
      email: email ?? this.email,
      isActive: isActive ?? this.isActive,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }
}