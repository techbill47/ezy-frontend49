import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Platform-backed storage for credentials and signed authorization material.
/// Never use shared preferences for secrets or role authorization.
class EzySecureStore {
  const EzySecureStore({this._storage = const FlutterSecureStorage()});

  final FlutterSecureStorage _storage;

  Future<String?> readAccessToken() => _storage.read(key: 'auth.accessToken');

  Future<void> writeAccessToken(String token) =>
      _storage.write(key: 'auth.accessToken', value: token);

  Future<void> deleteAccessToken() => _storage.delete(key: 'auth.accessToken');

  Future<String?> readRoleGrant() => _storage.read(key: 'auth.roleGrant');

  Future<void> writeRoleGrant(String signedGrant) =>
      _storage.write(key: 'auth.roleGrant', value: signedGrant);

  Future<void> deleteRoleGrant() => _storage.delete(key: 'auth.roleGrant');

  Future<String?> readCheckInPin() =>
      _storage.read(key: 'attendance.localCheckInPin');

  Future<void> writeCheckInPin(String pin) =>
      _storage.write(key: 'attendance.localCheckInPin', value: pin);

  Future<void> deleteCheckInPin() =>
      _storage.delete(key: 'attendance.localCheckInPin');
}
