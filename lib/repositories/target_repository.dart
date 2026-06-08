import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/target.dart';

/// Repository for loading target coordinates from static JSON file
class TargetRepository {
  /// Loads target data from the assets/mock_target.json file
  ///
  /// Throws [Exception] if the file cannot be loaded or parsed
  Future<Target> loadTarget() async {
    try {
      final String jsonString =
          await rootBundle.loadString('assets/mock_target.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      return Target.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load target data: $e');
    }
  }
}
