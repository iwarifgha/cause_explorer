import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/support_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SupportScreen extends StatefulWidget {
  final KindredCause cause;

  const SupportScreen({super.key, required this.cause});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final custom = TextEditingController();

  @override
  void dispose() {
    custom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<SupportViewModel>(),
    child: Consumer<SupportViewModel>(
      builder: (context, viewModel, _) => Scaffold(
        appBar: AppBar(
          title: const Text('Support cause'),
          backgroundColor: canvas,
        ),
        body: SafeArea(
          child: viewModel.isSuccess
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle, color: forest, size: 64),
                        const SizedBox(height: 16),
                        const Text(
                          'Thank you for your support',
                          style: TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 23,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.cause.title,
                          style: const TextStyle(color: muted),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Reference  ${viewModel.reference}',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            color: muted,
                          ),
                        ),
                        const SizedBox(height: 24),
                        primaryButton('Return to Cause', () => context.pop()),
                        TextButton(
                          onPressed: () => context.goNamed('home'),
                          child: const Text('Explore Causes'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: line),
                      ),
                      child: ListTile(
                        leading: photo(
                          widget.cause.image,
                          height: 58,
                          width: 58,
                        ),
                        title: Text(
                          widget.cause.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text('WaterWorks Kenya • Verified'),
                      ),
                    ),
                    const SizedBox(height: 24),
                    section('Choose an amount'),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [10, 25, 50, 100]
                          .map(
                            (value) => ChoiceChip(
                              label: Text('\$$value'),
                              selected:
                                  viewModel.amount == value &&
                                  viewModel.customAmount.isEmpty,
                              onSelected: (_) {
                                viewModel.selectAmount(value);
                                custom.clear();
                              },
                              selectedColor: const Color(0xFFDCECE1),
                              side: const BorderSide(color: line),
                              labelStyle: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Or enter a custom amount (USD)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: custom,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: viewModel.updateCustomAmount,
                      decoration: InputDecoration(
                        prefixText: '\$ ',
                        hintText: 'Other amount',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9F0EA),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.verified_user_outlined,
                            color: forest,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Selected contribution',
                                  style: TextStyle(color: muted),
                                ),
                                Text(
                                  '\$${viewModel.customAmount.isEmpty ? viewModel.amount : viewModel.customAmount}',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: forest,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    primaryButton('Send Support', () async {
                      final submitted = await viewModel.submit();
                      if (!submitted &&
                          context.mounted &&
                          viewModel.error != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(viewModel.error!)),
                        );
                      }
                    }),
                  ],
                ),
        ),
      ),
    ),
  );
}
