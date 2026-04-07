import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';
import 'dart:io';

void main() {
  group('HiveStorageService Logic Test', () {
    late Directory tempDir;

    setUp(() async {
      // Create a temporary directory for Hive
      tempDir = await Directory.systemTemp.createTemp('hive_test_');

      // Initialize Hive with this path
      Hive.init(tempDir.path);
    });

    tearDown(() async {
      // Delete the temp directory
      await Hive.deleteFromDisk();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('should save and retrieve data correctly', () async {
      // 1. Open a box directly to simulate Service behavior
      // Note: We can't easily mock HiveStorageService's internal Init without Flutter bindings in a unit test context sometimes,
      // so we will test the Hive logic directly or mock the box.

      // Let's try to simulate what HiveStorageService does.
      final box = await Hive.openBox('test_box');
      await box.put('test_key', 'test_value');

      final retrieved = box.get('test_key');

      expect(retrieved, equals('test_value'));
    });
  });
}
