/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CodeReview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodeReview._({
    this.id,
    required this.title,
    required this.language,
    required this.originalCode,
    required this.summary,
    required this.bugsAndRisks,
    required this.timeComplexity,
    required this.refactoredCode,
    required this.createdAt,
  });

  factory CodeReview({
    int? id,
    required String title,
    required String language,
    required String originalCode,
    required String summary,
    required String bugsAndRisks,
    required String timeComplexity,
    required String refactoredCode,
    required DateTime createdAt,
  }) = _CodeReviewImpl;

  factory CodeReview.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodeReview(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      language: jsonSerialization['language'] as String,
      originalCode: jsonSerialization['originalCode'] as String,
      summary: jsonSerialization['summary'] as String,
      bugsAndRisks: jsonSerialization['bugsAndRisks'] as String,
      timeComplexity: jsonSerialization['timeComplexity'] as String,
      refactoredCode: jsonSerialization['refactoredCode'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String language;

  String originalCode;

  String summary;

  String bugsAndRisks;

  String timeComplexity;

  String refactoredCode;

  DateTime createdAt;

  /// Returns a shallow copy of this [CodeReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodeReview copyWith({
    int? id,
    String? title,
    String? language,
    String? originalCode,
    String? summary,
    String? bugsAndRisks,
    String? timeComplexity,
    String? refactoredCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodeReview',
      if (id != null) 'id': id,
      'title': title,
      'language': language,
      'originalCode': originalCode,
      'summary': summary,
      'bugsAndRisks': bugsAndRisks,
      'timeComplexity': timeComplexity,
      'refactoredCode': refactoredCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodeReview',
      if (id != null) 'id': id,
      'title': title,
      'language': language,
      'originalCode': originalCode,
      'summary': summary,
      'bugsAndRisks': bugsAndRisks,
      'timeComplexity': timeComplexity,
      'refactoredCode': refactoredCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CodeReviewImpl extends CodeReview {
  _CodeReviewImpl({
    int? id,
    required String title,
    required String language,
    required String originalCode,
    required String summary,
    required String bugsAndRisks,
    required String timeComplexity,
    required String refactoredCode,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         language: language,
         originalCode: originalCode,
         summary: summary,
         bugsAndRisks: bugsAndRisks,
         timeComplexity: timeComplexity,
         refactoredCode: refactoredCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CodeReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodeReview copyWith({
    Object? id = _Undefined,
    String? title,
    String? language,
    String? originalCode,
    String? summary,
    String? bugsAndRisks,
    String? timeComplexity,
    String? refactoredCode,
    DateTime? createdAt,
  }) {
    return CodeReview(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      language: language ?? this.language,
      originalCode: originalCode ?? this.originalCode,
      summary: summary ?? this.summary,
      bugsAndRisks: bugsAndRisks ?? this.bugsAndRisks,
      timeComplexity: timeComplexity ?? this.timeComplexity,
      refactoredCode: refactoredCode ?? this.refactoredCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
