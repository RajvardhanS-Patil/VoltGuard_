class AppUser {
  const AppUser({
    required this.uid,
    required this.isAnonymous,
    this.role = 'guest',
    this.colonyId,
  });

  final String uid;
  final bool isAnonymous;
  
  /// Future-ready role support (e.g., 'admin', 'technician', 'guest')
  final String role;
  
  /// Colony the user is assigned to (e.g., 'sector_7g')
  final String? colonyId;

  AppUser copyWith({
    String? uid,
    bool? isAnonymous,
    String? role,
    String? colonyId,
  }) {
    return AppUser(
      uid: uid ?? this.uid,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      role: role ?? this.role,
      colonyId: colonyId ?? this.colonyId,
    );
  }
}
