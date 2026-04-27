import '/home/od8/test/dart/imp_local/vendor/meta-1.18.2/lib/meta.dart';

import 'context.dart';
import 'values.dart';

/// Abstract superclass of an XPath expression.
@immutable
abstract class XPathExpression {
  /// Evaluates the given XPath expression.
  XPathValue call(XPathContext context);
}
