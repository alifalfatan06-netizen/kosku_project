// ============================================================
// layanan_service.dart  -  PEMANGGILAN API MODUL LAYANAN
// PEMILIK: ANGGOTA 4
// Tiap resource = 1 CrudService (GET daftar/detail, POST, PUT, DELETE).
// Pemanggilan API sengaja ditaruh di services/, bukan di widget halaman.
// ============================================================
import '../models/complaint.dart';
import '../models/announcement.dart';
import '../models/staff.dart';
import '../utils/constants.dart';
import 'crud_service.dart';

final complaintService = CrudService<Complaint>(
  endpoint: Endpoints.complaints,
  fromJson: Complaint.fromJson,
);

final announcementService = CrudService<Announcement>(
  endpoint: Endpoints.announcements,
  fromJson: Announcement.fromJson,
);

final staffService = CrudService<Staff>(
  endpoint: Endpoints.staff,
  fromJson: Staff.fromJson,
);
