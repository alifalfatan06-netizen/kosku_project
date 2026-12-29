// ============================================================
// properti_service.dart  -  PEMANGGILAN API MODUL PROPERTI
// PEMILIK: ANGGOTA 1
// Tiap resource = 1 CrudService (GET daftar/detail, POST, PUT, DELETE).
// Pemanggilan API sengaja ditaruh di services/, bukan di widget halaman.
// ============================================================
import '../models/room.dart';
import '../models/room_type.dart';
import '../models/facility.dart';
import '../utils/constants.dart';
import 'crud_service.dart';

final roomService = CrudService<Room>(
  endpoint: Endpoints.rooms,
  fromJson: Room.fromJson,
);

final roomTypeService = CrudService<RoomType>(
  endpoint: Endpoints.roomTypes,
  fromJson: RoomType.fromJson,
);

final facilityService = CrudService<Facility>(
  endpoint: Endpoints.facilities,
  fromJson: Facility.fromJson,
);
