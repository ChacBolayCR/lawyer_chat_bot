import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/app_user.dart';

class UserModel extends AppUser {
  UserModel({
    required super.id,
    required super.email,
    required super.plan,
    required super.messageCount,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      email: map['email'],
      plan: _parsePlan(map['plan']),
      messageCount: map['messageCount'] ?? 0,
    );
  }

  static UserPlan _parsePlan(String plan) {
    switch (plan) {
      case 'premium':
        return UserPlan.premium;
      case 'basic':
      default:
        return UserPlan.basic;
    }
  }
}