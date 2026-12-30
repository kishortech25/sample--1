import 'package:flutter/material.dart';
import '../models/entities.dart';
import '../repositories/shelter_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

class DonationsScreen extends StatelessWidget {
  const DonationsScreen({super.key, required this.repo});

  final ShelterRepository repo;

  @override
  Widget build(BuildContext context) {
    final canManage = repo.currentRole.canManageDonations;
    final monetary = repo.monetaryTotal();
    final inKind = repo.inKindCount();

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              onPressed: () => _showAddDonationDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('Record Donation'),
            )
          : null,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
        children: [
          Card(
            color: ShelterTheme.healthyGreen.withValues(alpha: 0.08),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Monetary Total (Reconciled)', style: TextStyle(fontSize: 12, color: Colors.black54)),
                        Text(
                          '₹${monetary.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: ShelterTheme.healthyGreen),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('In-Kind Units', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      Text(
                        inKind.toStringAsFixed(0),
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: ShelterTheme.secondaryAmber),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Note: Offline ledger only — this app does not process live payments.',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          ...repo.donations.map(
            (d) => Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: d.type.isMonetary
                      ? ShelterTheme.healthyGreen.withValues(alpha: 0.14)
                      : ShelterTheme.secondaryAmber.withValues(alpha: 0.14),
                  child: Icon(
                    d.type.isMonetary ? Icons.payments_outlined : Icons.inventory_2_outlined,
                    color: d.type.isMonetary ? ShelterTheme.healthyGreen : ShelterTheme.secondaryAmber,
                  ),
                ),
                title: Text(
                  d.type.isMonetary
                      ? '₹${d.amountOrQty.toStringAsFixed(2)} • ${d.purpose}'
                      : '${d.amountOrQty.toStringAsFixed(0)} ${d.currencyOrUnit} • ${d.purpose}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${d.type.label} • ${d.isAnonymous ? "Anonymous" : d.donorName} • '
                  '${d.date.toIso8601String().substring(0, 10)}'
                  '${d.restrictedFund ? "\nRestricted Fund" : ""}',
                ),
                trailing: d.restrictedFund
                    ? const StatusBadge(
                        label: 'Restricted',
                        icon: Icons.lock_outline,
                        color: ShelterTheme.secondaryAmber,
                      )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddDonationDialog(BuildContext context) {
    final amountCtrl = TextEditingController();
    final unitCtrl = TextEditingController(text: 'INR');
    final purposeCtrl = TextEditingController();
    final donorCtrl = TextEditingController();
    var type = DonationType.cash;
    var restricted = false;
    var anonymous = true;
    String? errorMsg;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Record Donation'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (errorMsg != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(errorMsg!, style: const TextStyle(color: ShelterTheme.urgentRed)),
                  ),
                DropdownButtonFormField<DonationType>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Type'),
                  items: DonationType.values
                      .map((t) => DropdownMenuItem(value: t, child: Text(t.label)))
                      .toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setDialogState(() {
                      type = v;
                      unitCtrl.text = v.isMonetary ? 'INR' : 'units';
                    });
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: type.isMonetary ? 'Amount *' : 'Quantity *',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: unitCtrl,
                  decoration: const InputDecoration(labelText: 'Currency / Unit'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: purposeCtrl,
                  decoration: const InputDecoration(labelText: 'Purpose *'),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Restricted fund'),
                  value: restricted,
                  onChanged: (v) => setDialogState(() => restricted = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Anonymous donor'),
                  value: anonymous,
                  onChanged: (v) => setDialogState(() => anonymous = v),
                ),
                if (!anonymous)
                  TextField(
                    controller: donorCtrl,
                    decoration: const InputDecoration(labelText: 'Donor Name (Optional)'),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final val = double.tryParse(amountCtrl.text.trim()) ?? 0;
                if (val <= 0 || purposeCtrl.text.trim().isEmpty) {
                  setDialogState(() => errorMsg = 'Enter a positive amount and purpose.');
                  return;
                }
                final err = repo.addDonation(
                  Donation(
                    id: 'don-${DateTime.now().millisecondsSinceEpoch}',
                    date: DateTime.now(),
                    type: type,
                    amountOrQty: val,
                    currencyOrUnit: unitCtrl.text.trim().isEmpty ? 'INR' : unitCtrl.text.trim(),
                    purpose: purposeCtrl.text.trim(),
                    donorName: anonymous ? 'Anonymous' : donorCtrl.text.trim(),
                    restrictedFund: restricted,
                    isAnonymous: anonymous,
                  ),
                );
                if (err != null) {
                  setDialogState(() => errorMsg = err);
                } else {
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
