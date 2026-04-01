import '../../models/doctor.dart';
import '../demo_doctors.dart';
import '../network/api_client.dart';

class DoctorRepository {
  DoctorRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<List<Doctor>> fetchDoctors() async {
    try {
      final payload = await _apiClient.getJson('/api/doctors');
      final list = _extractList(
        payload,
        fallbackKeys: const ['data', 'items', 'doctors'],
      );
      if (list.isEmpty) {
        return demoDoctors;
      }
      return list
          .whereType<Map<String, dynamic>>()
          .map(Doctor.fromJson)
          .toList(growable: false);
    } catch (_) {
      return demoDoctors;
    }
  }

  List<dynamic> _extractList(
    dynamic payload, {
    required List<String> fallbackKeys,
  }) {
    if (payload is List<dynamic>) {
      return payload;
    }

    if (payload is Map<String, dynamic>) {
      for (final key in fallbackKeys) {
        final value = payload[key];
        if (value is List<dynamic>) {
          return value;
        }
      }
    }

    return const [];
  }
}
