import 'user.dart';
import 'profile.dart';
import 'tracking.dart';

class SignupResponse {
  final String message;
  final User user;
  final Profile profile;
  final Tracking tracking;

  SignupResponse({
    required this.message,
    required this.user,
    required this.profile,
    required this.tracking,
  });

  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      message: json['message'],
      user: User.fromJson(json['user']),
      profile: Profile.fromJson(json['profile']),
      tracking: Tracking.fromJson(json['tracking']),
    );
  }
} 