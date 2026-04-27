// Copyright (c) 2020, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import '/home/od8/test/dart/imp_local/vendor/http-1.6.0/lib/http.dart' as http;
import '/home/od8/test/dart/imp_local/vendor/http-1.6.0/lib/retry.dart';

Future<void> main() async {
  final client = RetryClient(http.Client());
  try {
    print(await client.read(Uri.http('example.org', '')));
  } finally {
    client.close();
  }
}
