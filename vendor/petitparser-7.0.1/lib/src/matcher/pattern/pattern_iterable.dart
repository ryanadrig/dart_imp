import '/home/od8/test/dart/imp_local/vendor/dart_collection/collection.dart';

import '/home/od8/test/dart/imp_local/vendor/meta-1.18.2/lib/meta.dart';

import 'parser_match.dart';
import 'parser_pattern.dart';
import 'pattern_iterator.dart';

@immutable
class PatternIterable extends IterableBase<ParserMatch> {
  const PatternIterable(this.pattern, this.input, this.start);

  final ParserPattern pattern;
  final String input;
  final int start;

  @override
  Iterator<ParserMatch> get iterator =>
      PatternIterator(pattern, pattern.parser, input, start);
}
