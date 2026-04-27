import '/home/od8/test/dart/imp_local/vendor/meta-1.18.2/lib/meta.dart';

import '../../core/parser.dart';
import '../predicate/character.dart';
import 'predicate/whitespace.dart';

/// Returns a parser that accepts any whitespace character.
@useResult
Parser<String> whitespace({String message = 'whitespace expected'}) =>
    CharacterParser(const WhitespaceCharPredicate(), message);
