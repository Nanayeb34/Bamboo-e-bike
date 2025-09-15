import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'network/dio_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

final authTokenProvider = StateProvider<String?>((ref) => null);

final dioProvider = Provider<DioClient>((ref) {
  final token = ref.watch(authTokenProvider);
  return DioClient(authToken: token);
});

final userFirstNameProvider = FutureProvider<String?>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final direct = prefs.getString('user_name');
  if (direct != null && direct.trim().isNotEmpty) {
    return direct.trim().split(' ').first;
  }
  final legacy = prefs.getString('bamboo_bike_user');
  if (legacy != null && legacy.isNotEmpty) {
    final match = RegExp(r'name:\s*([^,}]+)').firstMatch(legacy);
    if (match != null) {
      final full = match.group(1)!.trim();
      return full.split(' ').first;
    }
  }
  return null;
});

final userSchoolProvider = FutureProvider<String?>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('user_school');
});
