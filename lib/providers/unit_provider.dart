import 'package:flutter/material.dart';
import '../data/models/unit_model.dart';

class UnitProvider extends ChangeNotifier {
  final List<Unit> _units = [
    Unit(id: '1', roomNumber: 'A-01', tenantName: 'Yofandy Akbar', rentPrice: 1500000, isPaid: true),
    Unit(id: '2', roomNumber: 'A-02', tenantName: 'Budi Santoso', rentPrice: 1200000),
  ];

  List<Unit> get units => _units;

  // Logic: Hitung Total Pemasukan
  int get totalRevenue => _units.where((u) => u.isPaid).fold(0, (sum, item) => sum + item.rentPrice);

  // Logic: Hitung Yang Belum Bayar
  int get pendingRevenue => _units.where((u) => !u.isPaid).fold(0, (sum, item) => sum + item.rentPrice);

  void toggleStatus(String id) {
    final index = _units.indexWhere((u) => u.id == id);
    _units[index].isPaid = !_units[index].isPaid;
    notifyListeners();
  }

  // lib/providers/unit_provider.dart
void addUnit(String room, String name, int price) {
  final newUnit = Unit(
    id: DateTime.now().toString(),
    roomNumber: room,
    tenantName: name,
    rentPrice: price,
    isPaid: false,
  );
  _units.add(newUnit);
  notifyListeners();
}
}