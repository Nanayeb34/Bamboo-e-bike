import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../core/providers.dart';
import '../models/station.dart';
import '../models/pricing.dart';
import '../models/pricing.dart' as models;

class ApiRepository {
  ApiRepository(this._dio);
  final Dio _dio;

  Future<List<Station>> fetchStations() async {
    final res = await _dio.get('/stations');
    final data = (res.data as List).cast<Map<String, dynamic>>();
    return data.map(Station.fromJson).toList();
  }

  Future<List<Bike>> fetchBikes(String stationId) async {
    final res =
        await _dio.get('/bikes', queryParameters: {'stationId': stationId});
    final data = (res.data as List).cast<Map<String, dynamic>>();
    return data.map(Bike.fromJson).toList();
  }

  Future<List<PricingPackage>> fetchPricing() async {
    final res = await _dio.get('/pricing');
    final data = (res.data as List).cast<Map<String, dynamic>>();
    return data.map(PricingPackage.fromJson).toList();
  }

  Future<models.Wallet> fetchWallet() async {
    final res = await _dio.get('/wallet');
    return models.Wallet.fromJson((res.data as Map).cast<String, dynamic>());
  }

  Future<models.Wallet> topUpWallet(double amountGhs) async {
    final res =
        await _dio.post('/wallet/topup', data: {'amountGhs': amountGhs});
    return models.Wallet.fromJson((res.data as Map).cast<String, dynamic>());
  }

  Future<Map<String, dynamic>> startRide(
      {String? reservationId,
      required String bikeId,
      String? packageId}) async {
    final res = await _dio.post('/rides/start', data: {
      'reservationId': reservationId,
      'bikeId': bikeId,
      'packageId': packageId,
    });
    return (res.data as Map).cast<String, dynamic>();
  }

  Future<Map<String, dynamic>> stopRide({required String rideId}) async {
    final res = await _dio.post('/rides/stop', data: {'rideId': rideId});
    return (res.data as Map).cast<String, dynamic>();
  }

  Future<List<Map<String, dynamic>>> fetchMyRides() async {
    final res = await _dio.get('/rides/me');
    return (res.data as List).cast<Map<String, dynamic>>();
  }

  Future<void> submitFeedback(
      {required int rating,
      String? category,
      String? message,
      String? rideId}) async {
    await _dio.post('/feedback', data: {
      'rating': rating,
      'category': category,
      'message': message,
      'rideId': rideId,
    });
  }
}

final apiRepositoryProvider = Provider<ApiRepository>((ref) {
  final dio = ref.watch(dioProvider).dio;
  return ApiRepository(dio);
});

final stationsProvider = FutureProvider.autoDispose<List<Station>>((ref) async {
  final repo = ref.watch(apiRepositoryProvider);
  return repo.fetchStations();
});

final walletProvider = FutureProvider<models.Wallet>((ref) async {
  final repo = ref.watch(apiRepositoryProvider);
  return repo.fetchWallet();
});

final ridesProvider =
    FutureProvider.autoDispose<List<Map<String, dynamic>>>((ref) async {
  final repo = ref.watch(apiRepositoryProvider);
  return repo.fetchMyRides();
});
