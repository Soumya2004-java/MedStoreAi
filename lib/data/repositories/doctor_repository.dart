import '../../models/doctor.dart';
import '../demo_doctors.dart';

class DoctorRepository {
  Future<List<Doctor>> fetchDoctors() async => demoDoctors;
}
