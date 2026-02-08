import 'dart:async';

import '../models/models.dart';

class MockApi {
  // Simulate network call to fetch small dataset
  static Future<Section> fetchSmallSection({Duration delay = const Duration(milliseconds: 300)}) async {
    await Future.delayed(delay);
    return Section.fromSmallData();
  }

  // Simulate network call to fetch large dataset
  static Future<Section> fetchLargeSection({Duration delay = const Duration(milliseconds: 300)}) async {
    await Future.delayed(delay);
    return Section.fromLargeData();
  }
}
