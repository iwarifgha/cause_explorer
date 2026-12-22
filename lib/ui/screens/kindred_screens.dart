import 'package:flutter/material.dart';
import 'package:cause_explorer/core/theme/kindred_theme.dart';
import 'package:cause_explorer/core/widgets/kindred_widgets.dart';
import 'package:cause_explorer/model/kindred_cause.dart';

 











class SupportScreen extends StatefulWidget {
  final KindredCause cause;

  const SupportScreen({super.key, required this.cause});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  int amount = 25;
  final custom = TextEditingController();
  bool success = false;

  @override
  void dispose() {
    custom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support cause'),
        backgroundColor: canvas,
      ),
      body: SafeArea(
        child: success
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
                      const Text(
                        'Reference  KND-2026-8492',
                        style: TextStyle(fontFamily: 'monospace', color: muted),
                      ),
                      const SizedBox(height: 24),
                      primaryButton(
                        'Return to Cause',
                        () => Navigator.pop(context),
                      ),
                      TextButton(
                        onPressed: () => Navigator.popUntil(
                          context,
                          (route) => route.isFirst,
                        ),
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
                      leading: photo(widget.cause.image, height: 58, width: 58),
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
                            selected: amount == value && custom.text.isEmpty,
                            onSelected: (_) => setState(() {
                              amount = value;
                              custom.clear();
                            }),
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
                    onChanged: (_) => setState(() {}),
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
                        const Icon(Icons.verified_user_outlined, color: forest),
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
                                '\$${custom.text.isEmpty ? amount : custom.text}',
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
                  primaryButton('Send Support', () {
                    final value = custom.text.isEmpty
                        ? amount.toDouble()
                        : double.tryParse(custom.text);
                    if (value == null || value < 5) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please enter at least \$5 to support this cause.',
                          ),
                        ),
                      );
                    } else {
                      setState(() => success = true);
                    }
                  }),
                ],
              ),
      ),
    );
  }
}















