import '/home/od8/test/dart/imp_local/vendor/meta-1.18.2/lib/meta.dart';

/// Predicate function of type [T].
typedef Predicate<T> = bool Function(T value);

@internal
Predicate<T> toPredicate<T>(
  Predicate<T>? predicate,
  bool? all, {
  bool otherwise = false,
}) {
  assert(
    predicate == null || all == null,
    'Only specify the predicate or a boolean value, not both',
  );
  if (predicate != null) return predicate;
  if (all != null) return (node) => all;
  return (node) => otherwise;
}
