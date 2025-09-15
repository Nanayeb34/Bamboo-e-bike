import 'package:flutter/material.dart';
import '../../common/data/api_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountWalletScreen extends ConsumerStatefulWidget {
  const AccountWalletScreen({super.key});

  @override
  ConsumerState<AccountWalletScreen> createState() => _AccountWalletScreenState();
}

class _AccountWalletScreenState extends ConsumerState<AccountWalletScreen> {
  final _customController = TextEditingController();

  @override
  void dispose() {
    _customController.dispose();
    super.dispose();
  }

  Future<void> _topUp(double amount) async {
    final repo = ref.read(apiRepositoryProvider);
    await repo.topUpWallet(amount);
    ref.invalidate(walletProvider);
  }

  @override
  Widget build(BuildContext context) {
    final walletAsync = ref.watch(walletProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16A34A),
        foregroundColor: Colors.white,
        title: const Text('Wallet'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          walletAsync.when(
            data: (w) => Card(
              color: const Color(0xFFF0FDF4),
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Color(0xFFBBF7D0)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Current Balance', style: TextStyle(color: Color(0xFF065F46))),
                  ),
                  const SizedBox(height: 8),
                  Text('GH₵ ${w.balanceGhs.toStringAsFixed(2)}', style: const TextStyle(fontSize: 28, color: Color(0xFF16A34A))),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
                      onPressed: () {},
                      child: const Text('Top Up Balance'),
                    ),
                  ),
                ]),
              ),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => const Text('Failed to load wallet'),
          ),
          const SizedBox(height: 12),

          // Payment Methods
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Payment Methods', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.all(12),
                  child: Row(children: [
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: const Color(0xFF1D4ED8), borderRadius: BorderRadius.circular(8)),
                      child: const Text('MTN', style: TextStyle(color: Colors.white, fontSize: 10)),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(child: Text('MTN Mobile Money\n***‑***‑1234', maxLines: 2)),
                    OutlinedButton(onPressed: () {}, child: const Text('Primary'))
                  ]),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('Add Payment Method')),
              ]),
            ),
          ),

          const SizedBox(height: 12),

          // Payment Plans
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Payment Plans', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Row(children: const [
                  _PlanChip(title: 'Pay‑as‑you‑go', subtitle: 'GH₵ 0 base • GH₵ 0.50 / 15m', selected: true),
                  SizedBox(width: 8),
                  _PlanChip(title: 'Student Bundle', subtitle: 'GH₵ 15 / month • 2h/day', selected: false),
                ]),
              ]),
            ),
          ),

          const SizedBox(height: 12),

          // Quick Top Up + Custom
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Quick Top Up'),
                const SizedBox(height: 8),
                Wrap(spacing: 8, children: [
                  for (final amount in [10, 20, 50, 100])
                    OutlinedButton(onPressed: () => _topUp(amount.toDouble()), child: Text('GH₵ $amount'))
                ]),
                const SizedBox(height: 12),
                TextField(
                  controller: _customController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Custom Amount', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () {
                    final v = double.tryParse(_customController.text.trim());
                    if (v != null && v > 0) _topUp(v);
                  },
                  child: const Text('Add Custom Amount'),
                )
              ]),
            ),
          ),

          const SizedBox(height: 12),

          // Recent Transactions
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Recent Transactions', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                const _TxnRow(title: 'Ride from Library to Science Block', time: '2 hours ago', amount: '- GH₵ 2.50', negative: true),
                const Divider(height: 1),
                const _TxnRow(title: 'Mobile Money Top Up', time: '1 day ago', amount: '+ GH₵ 20.00', negative: false),
                const Divider(height: 1),
                const _TxnRow(title: 'Ride from Student Center to Sports Complex', time: '2 days ago', amount: '- GH₵ 3.00', negative: true),
                const SizedBox(height: 12),
                Center(child: OutlinedButton(onPressed: () {}, child: const Text('View All Transactions'))),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanChip extends StatelessWidget {
  const _PlanChip({required this.title, required this.subtitle, required this.selected});
  final String title;
  final String subtitle;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFEFFDF5) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: selected ? const Color(0xFFBBF7D0) : const Color(0xFFE5E7EB)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black87)),
        ]),
      ),
    );
  }
}

class _TxnRow extends StatelessWidget {
  const _TxnRow({required this.title, required this.time, required this.amount, required this.negative});
  final String title;
  final String time;
  final String amount;
  final bool negative;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title),
            Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ]),
          Text(amount, style: TextStyle(color: negative ? const Color(0xFFDC2626) : const Color(0xFF16A34A))),
        ],
      ),
    );
  }
}
