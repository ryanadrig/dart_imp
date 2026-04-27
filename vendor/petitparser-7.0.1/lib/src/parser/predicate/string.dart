import '/home/od8/test/dart/imp_local/vendor/collection-1.19.1/lib/collection.dart' show equalsIgnoreAsciiCase;
import '/home/od8/test/dart/imp_local/vendor/meta-1.18.2/lib/meta.dart';

import '../../core/parser.dart';
import 'predicate.dart';

/// Returns a parser that accepts the [string].
///
/// - [message] defines a custom error message.
/// - If [ignoreCase] is `true`, the string is matched in a case-insensitive
///   manner.
///
/// For example, `string('foo')` succeeds and consumes the input string
/// `'foo'`. Fails for any other input.
@useResult
Parser<String> string(
  String string, {
  String? message,
  bool ignoreCase = false,
}) => ignoreCase
    ? predicate(
        string.length,
        (value) => equalsIgnoreAsciiCase(string, value),
        message ?? '"$string" (case-insensitive) expected',
      )
    : predicate(
        string.length,
        (value) => string == value,
        message ?? '"$string" expected',
      );
