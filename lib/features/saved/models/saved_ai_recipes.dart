import 'package:uuid/uuid.dart';

class SavedAiRecipe {
  final String id;
  final String content;
  final String userQuery;
  final DateTime savedAt;
  final String language;

  const SavedAiRecipe({
    required this.id,
    required this.content,
    required this.userQuery,
    required this.savedAt,
    required this.language,
  });

  factory SavedAiRecipe.create({
    required String content,
    required String userQuery,
    required String language,
  }) {
    return SavedAiRecipe(
      id: const Uuid().v4(),
      content: content,
      userQuery: userQuery,
      savedAt: DateTime.now(),
      language: language,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'userQuery': userQuery,
      'savedAt': savedAt.toIso8601String(),
      'language': language,
    };
  }

  factory SavedAiRecipe.fromJson(Map<String, dynamic> json) {
    return SavedAiRecipe(
      id: json['id'] as String,
      content: json['content'] as String,
      userQuery: json['userQuery'] as String,
      savedAt: DateTime.parse(json['savedAt'] as String),
      language: json['language'] as String,
    );
  }

  /// Extract recipe title from markdown content
  String get title {
    final lines = content.split('\n');
    for (final line in lines) {
      if (line.startsWith('## ')) {
        return line.replaceFirst('## ', '').trim();
      }
    }
    return userQuery.length > 40
        ? '${userQuery.substring(0, 40)}...'
        : userQuery;
  }

  /// Extract preview (first 3 meaningful lines)
  String get preview {
    return content
        .replaceAll(RegExp(r'#+\s*'), '')
        .replaceAll(RegExp(r'\*+'), '')
        .split('\n')
        .where((l) => l.trim().isNotEmpty)
        .take(3)
        .join('\n');
  }
}
