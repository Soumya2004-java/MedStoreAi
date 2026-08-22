import '../../models/medicine.dart';
import '../demo_medicines.dart';

class MedicineRepository {
  Future<List<Medicine>> fetchMedicines() async => demoMedicines;
}
