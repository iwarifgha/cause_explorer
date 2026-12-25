import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/user_profile.dart';

class ProfileRepository {
  Future<ApiResult<UserProfile>> fetchProfile() async =>
      const Success<UserProfile>(
        UserProfile(
          initials: 'ML',
          name: 'Maya Lin',
          email: 'maya.lin@kindred.org',
          contributions: 12,
          causesSupported: 8,
          favorites: 2,
          appVersion: 'Kindred v2.4.0',
        ),
      );
}
