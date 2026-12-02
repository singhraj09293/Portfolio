// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class GithubUser {
  final String login;
  final String avatarUrl;
  final int repos;

  GithubUser({
    required this.login,
    required this.avatarUrl,
    required this.repos,
  });

  GithubUser copyWith({String? login, String? avatarUrl, int? repos}) {
    return GithubUser(
      login: login ?? this.login,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      repos: repos ?? this.repos,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'login': login,
      'avatarUrl': avatarUrl,
      'repos': repos,
    };
  }

  factory GithubUser.fromMap(Map<String, dynamic> map) {
    return GithubUser(
      login: map['login'] as String,
      avatarUrl: map['avatar_url'] as String,
      repos: map['public_repos'] as int,
    );
  }

  factory GithubUser.fromJson(Map<String, dynamic> source) =>
      GithubUser.fromMap(source);

  @override
  String toString() =>
      'GithubUser(login: $login, avtarUrl: $avatarUrl, repos: $repos)';

  @override
  bool operator ==(covariant GithubUser other) {
    if (identical(this, other)) return true;

    return other.login == login &&
        other.avatarUrl == avatarUrl &&
        other.repos == repos;
  }

  @override
  int get hashCode => login.hashCode ^ avatarUrl.hashCode ^ repos.hashCode;
}
