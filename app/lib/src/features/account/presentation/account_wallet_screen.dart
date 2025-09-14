import 'package:flutter/material.dart';
import '../../common/data/api_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountWalletScreen extends ConsumerStatefulWidget {
  const AccountWalletScreen({super.key});

  @override
  ConsumerState<AccountWalletScreen> createState() =>
      _AccountWalletScreenState();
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
                  const Text('Current Balance',
                      style: TextStyle(color: Color(0xFF065F46))),
                  const SizedBox(height: 8),
                  Text('GH₵ ${w.balanceGhs.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontSize: 28, color: Color(0xFF16A34A))),
                  const SizedBox(height: 12),
                  FilledButton(
                    style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF16A34A)),
                    onPressed: () {},
                    child: const Text('Top Up'),
                  )
                ]),
              ),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => const Text('Failed to load wallet'),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Quick Top Up'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final amount in [10, 20, 50, 100])
                        OutlinedButton(
                          onPressed: () => _topUp(amount.toDouble()),
                          child: Text('GH₵ $amount'),
                        )
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _customController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                        labelText: 'Custom Amount',
                        border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () {
                      final v = double.tryParse(_customController.text.trim());
                      if (v != null && v > 0) _topUp(v);
                    },
                    child: const Text('Add Custom Amount'),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
