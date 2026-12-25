// ============================================================
// penghuni_service.dart  -  PEMANGGILAN API MODUL PENGHUNI
// PEMILIK: ANGGOTA 2 || Penghuni
// Tiap resource = 1 CrudService (GET daftar/detail, POST, PUT, DELETE).
// Pemanggilan API sengaja ditaruh di services/, bukan di widget halaman.
// ============================================================
import '../models/tenant.dart';
import '../models/lease.dart';
import '../models/guest.dart';
import '../utils/constants.dart';
import 'crud_service.dart';

final tenantService = CrudService<Tenant>(
  endpoint: Endpoints.tenants,
  fromJson: Tenant.fromJson,
);

final leaseService = CrudService<Lease>(
  endpoint: Endpoints.leases,
  fromJson: Lease.fromJson,
);

final guestService = CrudService<Guest>(
  endpoint: Endpoints.guests,
  fromJson: Guest.fromJson,
);
