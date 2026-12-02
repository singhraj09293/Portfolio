// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class GithubRepos {
  final int id;
  final String name;
  final String? description;
  final String htmlUrl;
  final String? language;
  final int stargazersCount;

  GithubRepos({
    required this.id,
    required this.name,
    this.description,
    required this.htmlUrl,
    this.language,
    required this.stargazersCount,
  });

  GithubRepos copyWith({
    int? id,
    String? name,
    String? description,
    String? htmlUrl,
    String? language,
    int? stargazersCount,
  }) {
    return GithubRepos(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      htmlUrl: htmlUrl ?? this.htmlUrl,
      language: language ?? this.language,
      stargazersCount: stargazersCount ?? this.stargazersCount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'htmlUrl': htmlUrl,
      'language': language,
      'stargazersCount': stargazersCount,
    };
  }

  factory GithubRepos.fromMap(Map<String, dynamic> map) {
    return GithubRepos(
      id: map['id'] as int,
      name: map['name'] as String,
      description: map['description'] != null
          ? map['description'] as String
          : null,
      htmlUrl: map['html_url'] as String,
      language: map['language'] != null ? map['language'] as String : null,
      stargazersCount: (map['stargazers_count'] ?? 0) as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory GithubRepos.fromJson(String source) =>
      GithubRepos.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'GithubRepos(id: $id, name: $name, description: $description, htmlUrl: $htmlUrl, language: $language, stargazersCount: $stargazersCount)';
  }

  @override
  bool operator ==(covariant GithubRepos other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.description == description &&
        other.htmlUrl == htmlUrl &&
        other.language == language &&
        other.stargazersCount == stargazersCount;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        htmlUrl.hashCode ^
        language.hashCode ^
        stargazersCount.hashCode;
  }
}
