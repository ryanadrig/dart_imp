import '/home/od8/test/dart/imp_local/vendor/meta-1.18.2/lib/meta.dart';

import '../../core/parser.dart';

/// Interface of a parser that can be resolved to another one.
abstract class ResolvableParser<R> implements Parser<R> {
  /// Resolves this parser with another one of the same type.
  @useResult
  Parser<R> resolve();
}
