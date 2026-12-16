import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ReviewEndpoint extends Endpoint {
  static const _geminiModels = [
    'gemini-3.6-flash',
    'gemini-3.5-flash-lite',
    'gemini-3.1-flash-lite',
    'gemini-3.8-flash',
    'gemini-4-hydrogen',
  ];

  Future<CodeReview> analyzeCode(
    Session session,
    String title,
    String language,
    String code,
  ) async {
    try {
      final apiKey = session.passwords['geminiApiKey'];
      if (apiKey == null || apiKey.isEmpty) {
        throw Exception('Missing geminiApiKey in config/passwords.yaml');
      }

      final requestBody = jsonEncode({
        'contents': [
          {
            'parts': [
              {
                'text':
                    '''
Review the following $language code. Return only strict JSON with exactly these string keys:
"summary", "bugsAndRisks", "timeComplexity", and "refactoredCode".
In "timeComplexity", explain both time and space complexity.
Do not wrap the JSON in markdown fences.

Title: $title
Code:
$code
''',
              },
            ],
          },
        ],
        'generationConfig': {'responseMimeType': 'application/json'},
      });

      http.Response? response;
      var overloadedModelCount = 0;
      for (var index = 0; index < _geminiModels.length; index++) {
        final model = _geminiModels[index];
        final modelResponse = await _postGemini(
          _geminiUriFor(model),
          apiKey,
          requestBody,
        );

        if (modelResponse.statusCode == 200) {
          response = modelResponse;
          break;
        }
        if (_isTransientGeminiStatus(modelResponse.statusCode)) {
          overloadedModelCount++;
          if (index < _geminiModels.length - 1) {
            await Future<void>.delayed(const Duration(seconds: 1));
          }
          continue;
        }
        if (modelResponse.statusCode == 404) {
          continue;
        }

        throw Exception(
          'Gemini model "$model" failed with status '
          '${modelResponse.statusCode}: ${modelResponse.body}',
        );
      }

      late final CodeReview review;
      if (response == null) {
        if (overloadedModelCount != _geminiModels.length) {
          throw Exception(
            'No configured Gemini model returned a usable response.',
          );
        }

        session.log(
          'All configured Gemini models are overloaded; using static analysis.',
          level: LogLevel.warning,
        );
        review = _buildStaticReview(title, language, code);
      } else {
        final apiResponse = jsonDecode(response.body);
        if (apiResponse is! Map<String, dynamic>) {
          throw const FormatException('Gemini returned an invalid response.');
        }
        final candidates = apiResponse['candidates'];
        if (candidates is! List || candidates.isEmpty) {
          throw const FormatException(
            'Gemini response did not contain a result.',
          );
        }
        final content = candidates.first;
        if (content is! Map<String, dynamic>) {
          throw const FormatException('Gemini returned an invalid candidate.');
        }
        final responseContent = content['content'];
        if (responseContent is! Map<String, dynamic>) {
          throw const FormatException(
            'Gemini returned an invalid content block.',
          );
        }
        final parts = responseContent['parts'];
        if (parts is! List ||
            parts.isEmpty ||
            parts.first is! Map<String, dynamic>) {
          throw const FormatException(
            'Gemini response did not contain review text.',
          );
        }
        final text = parts.first['text'];
        if (text is! String) {
          throw const FormatException('Gemini review text was not a string.');
        }

        final reviewJson = _decodeReviewJson(text);
        review = CodeReview(
          title: title,
          language: language,
          originalCode: code,
          summary: reviewJson['summary'] as String,
          bugsAndRisks: reviewJson['bugsAndRisks'] as String,
          timeComplexity: reviewJson['timeComplexity'] as String,
          refactoredCode: reviewJson['refactoredCode'] as String,
          createdAt: DateTime.now(),
        );
      }

      return await CodeReview.db.insertRow(session, review);
    } catch (error, stackTrace) {
      session.log(
        'Failed to analyze code review.',
        level: LogLevel.error,
        exception: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<List<CodeReview>> getHistory(Session session) {
    return CodeReview.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<bool> deleteReview(Session session, int id) async {
    await CodeReview.db.deleteWhere(
      session,
      where: (t) => t.id.equals(id),
    );
    return true;
  }
}

Uri _geminiUriFor(String model) => Uri.https(
  'generativelanguage.googleapis.com',
  '/v1beta/models/$model:generateContent',
);

Future<http.Response> _postGemini(
  Uri uri,
  String apiKey,
  String requestBody,
) => http.post(
  uri.replace(queryParameters: {'key': apiKey}),
  headers: {'Content-Type': 'application/json'},
  body: requestBody,
);

bool _isTransientGeminiStatus(int statusCode) =>
    statusCode == 429 || statusCode == 503;

CodeReview _buildStaticReview(String title, String language, String code) {
  final nestedLoops = _hasNestedLoops(code);
  final hasPrints = RegExp(r'\bprint\s*\(').hasMatch(code);
  final hasHardcodedSecrets = RegExp(
    r'''\b(?:api[_-]?key|client[_-]?secret|secret|password|passwd|token|credential)\b\s*[:=]\s*(['"])[^'"\r\n]{4,}\1''',
    caseSensitive: false,
  ).hasMatch(code);
  final hasErrorHandling =
      RegExp(r'\btry\b[\s\S]*?\b(?:catch|on\s+\w+)\b').hasMatch(code) ||
      RegExp(r'\.catchError\s*\(').hasMatch(code);

  final findings = <String>[];
  if (nestedLoops) {
    findings.add(
      'Nested loops were detected; this may result in O(n^2) time complexity.',
    );
  }
  if (hasPrints) {
    findings.add(
      'Print statements were detected; remove or gate them in production code.',
    );
  }
  if (hasHardcodedSecrets) {
    findings.add(
      'A possible hardcoded secret assignment was detected. Rotate it if real '
      'and load secrets from secure configuration.',
    );
  }
  if (!hasErrorHandling) {
    findings.add(
      'No try/catch or equivalent error-handling pattern was detected; '
      'review fallible operations.',
    );
  }
  if (findings.isEmpty) {
    findings.add(
      'No targeted risk patterns were detected by the static fallback.',
    );
  }

  return CodeReview(
    title: title,
    language: language,
    originalCode: code,
    summary:
        'Gemini models were temporarily unavailable. This is a heuristic '
        'static report; the source was not refactored.',
    bugsAndRisks: findings.join('\n'),
    timeComplexity: nestedLoops
        ? 'Time: potential O(n^2) due to nested loops. '
              'Space: not reliably inferred by the static fallback.'
        : 'Time and space complexity could not be reliably inferred by the '
              'static fallback.',
    refactoredCode: code,
    createdAt: DateTime.now(),
  );
}

bool _hasNestedLoops(String code) {
  final loops = RegExp(
    r'\b(?:for|while)\s*\([^{}]*\)\s*\{',
  ).allMatches(code).toList();

  for (final outerLoop in loops) {
    final openingBrace = code.indexOf('{', outerLoop.start);
    var depth = 0;
    for (var index = openingBrace; index < code.length; index++) {
      if (code[index] == '{') {
        depth++;
      } else if (code[index] == '}') {
        depth--;
        if (depth == 0) {
          if (loops.any(
            (innerLoop) =>
                innerLoop.start > openingBrace && innerLoop.start < index,
          )) {
            return true;
          }
          break;
        }
      }
    }
  }

  return false;
}

Map<String, dynamic> _decodeReviewJson(String text) {
  final withoutFences = text
      .trim()
      .replaceFirst(RegExp(r'^```(?:json)?\s*', caseSensitive: false), '')
      .replaceFirst(RegExp(r'\s*```$'), '')
      .trim();
  final jsonStart = withoutFences.indexOf('{');
  final jsonEnd = withoutFences.lastIndexOf('}');
  if (jsonStart < 0 || jsonEnd < jsonStart) {
    throw const FormatException(
      'Gemini response did not contain a JSON object.',
    );
  }

  final decoded = jsonDecode(withoutFences.substring(jsonStart, jsonEnd + 1));
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('Gemini review was not a JSON object.');
  }

  for (final key in [
    'summary',
    'bugsAndRisks',
    'timeComplexity',
    'refactoredCode',
  ]) {
    if (decoded[key] is! String) {
      throw FormatException('Gemini review is missing string field "$key".');
    }
  }

  return decoded;
}
