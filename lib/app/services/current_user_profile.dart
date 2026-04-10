class CurrentUserProfile {
  static String actorName = 'local_user';

  static void setActorName(String value) {
    final trimmed = value.trim();
    actorName = trimmed.isEmpty ? 'local_user' : trimmed;
  }
}