import '/home/od8/test/dart/imp_local/vendor/dart_async/async.dart';

class MinioByteStream extends StreamView<List<int>> {
  MinioByteStream.fromStream({
    required Stream<List<int>> stream,
    required this.contentLength,
  }) : super(stream);

  final int? contentLength;
}
