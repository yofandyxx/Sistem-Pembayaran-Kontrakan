import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:kontrakan_apl/providers/unit_provider.dart';
import 'package:kontrakan_apl/core/app_theme.dart';
import 'package:kontrakan_apl/data/models/unit_model.dart'; // Import model untuk memastikan tipe data 'Unit' terbaca

class DashboardScreen extends StatelessWidget {
  final currency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UnitProvider>(context);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // HEADER LUXURY
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            stretch: true,
            backgroundColor: AppTheme.primary,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.primary, Color(0xFF1E293B)],
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    Text("Total Pemasukan", 
                      style: GoogleFonts.plusJakartaSans(color: Colors.white60, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(currency.format(provider.totalRevenue), 
                      style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800, letterSpacing: -1)),
                    const SizedBox(height: 20),
                    _buildSummaryCards(provider),
                  ],
                ),
              ),
            ),
          ),

          // SECTION TITLE
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Manajemen Unit", 
                    style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                    child: Text("${provider.units.length} Unit", 
                      style: const TextStyle(color: AppTheme.primary, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),

          // LIST UNIT (DIPERBAIKI AGAR TIDAK ERROR ARGUMENT)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final unit = provider.units[index]; // Mengambil satu objek Unit
                  return _buildModernUnitCard(unit, provider, context);
                },
                childCount: provider.units.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddUnitSheet(context),
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text("Unit Baru", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildSummaryCards(UnitProvider provider) {
    return Row(
      children: [
        _miniCard("Belum Bayar", currency.format(provider.pendingRevenue), Colors.orangeAccent),
        const SizedBox(width: 12),
        _miniCard("Tingkat Hunian", "95%", Colors.blueAccent),
      ],
    );
  }

  Widget _miniCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10)),
            Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildModernUnitCard(Unit unit, UnitProvider provider, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: AppTheme.primary.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(14)),
            child: Center(child: Text(unit.roomNumber, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary))),
          ),
          title: Text(unit.tenantName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(currency.format(unit.rentPrice), style: const TextStyle(color: Colors.grey, fontSize: 13)),
          trailing: _statusBadge(unit.isPaid),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: unit.isPaid ? Colors.red.shade200 : Colors.green.shade200),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                      ),
                      onPressed: () => provider.toggleStatus(unit.id),
                      icon: Icon(unit.isPaid ? Icons.close : Icons.check, size: 18, color: unit.isPaid ? Colors.red : Colors.green),
                      label: Text(unit.isPaid ? "Batalkan Lunas" : "Set Lunas", 
                        style: TextStyle(color: unit.isPaid ? Colors.red : Colors.green)),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(bool isPaid) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isPaid ? AppTheme.success.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        isPaid ? "LUNAS" : "TAGIHAN",
        style: TextStyle(color: isPaid ? AppTheme.success : Colors.red, fontSize: 10, fontWeight: FontWeight.w800),
      ),
    );
  }

  // --- FUNCTIONS (ADD UNIT) ---

  void _showAddUnitSheet(BuildContext context) {
    final roomController = TextEditingController();
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final provider = Provider.of<UnitProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          left: 24, right: 24, top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))),
            const SizedBox(height: 24),
            Text("Tambah Unit Properti", style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            _buildInputField(roomController, "Nomor Kamar", Icons.meeting_room_rounded),
            const SizedBox(height: 16),
            _buildInputField(nameController, "Nama Penyewa", Icons.person_rounded),
            const SizedBox(height: 16),
            _buildInputField(priceController, "Harga Sewa (Rp)", Icons.payments_rounded, isNumber: true),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                onPressed: () {
                  if (roomController.text.isNotEmpty && priceController.text.isNotEmpty) {
                    provider.addUnit(
                      roomController.text,
                      nameController.text,
                      int.parse(priceController.text.replaceAll(RegExp(r'[^0-9]'), '')),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text("Simpan Data Unit", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(TextEditingController controller, String label, IconData icon, {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, size: 20, color: AppTheme.primary),
        labelText: label,
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      ),
    );
  }
}