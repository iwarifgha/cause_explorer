class UserProfile {
  const UserProfile({
    required this.initials,
    required this.name,
    required this.email,
    required this.contributions,
    required this.causesSupported,
    required this.favorites,
    required this.appVersion,
  });

  final String initials;
  final String name;
  final String email;
  final int contributions;
  final int causesSupported;
  final int favorites;
  final String appVersion;
}
