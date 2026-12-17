import 'package:rentify/models/app_user.dart';

const List<AppUser> mockUsers = [
  AppUser(
    id: '1',
    firstName: 'Ana',
    lastName: 'Petrovic',
    email: 'ana@example.com',
    phone: '0600000001',
  ),

  AppUser(
    id: '2',
    firstName: 'Marko',
    lastName: 'Jovanovic',
    email: 'marko@example.com',
    phone: '0600000002',
  ),

  AppUser(
    id: '3',
    firstName: 'Rentify',
    lastName: 'Admin',
    email: 'admin@example.com',
    phone: '0600000003',
    role: UserRole.admin,
  ),
];
