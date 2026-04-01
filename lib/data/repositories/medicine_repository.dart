import '../../models/medicine.dart';
import '../demo_medicines.dart';
import '../network/api_client.dart';

class MedicineRepository {
  MedicineRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<List<Medicine>> fetchMedicines() async {
    try {
      final payload = await _apiClient.getJson('/api/medicines');
      final list = _extractList(
        payload,
        fallbackKeys: const ['data', 'items', 'medicines'],
      );
      if (list.isEmpty) {
        return demoMedicines;
      }
      return list
          .whereType<Map<String, dynamic>>()
          .map(Medicine.fromJson)
          .toList(growable: false);
    } catch (_) {
      return demoMedicines;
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
