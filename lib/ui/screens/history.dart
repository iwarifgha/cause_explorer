import 'package:cause_explorer/core/theme/kindred_theme.dart';
import 'package:cause_explorer/core/widgets/kindred_widgets.dart';
import 'package:material_ui/material_ui.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String filter = 'All';
  final rows = [
    (
      'Clean Water for Turkana',
      'Dec 18, 2026',
      'KND-2026-8419',
      'Successful',
      Icons.check_circle,
    ),
    (
      'Solar Classrooms Initiative',
      'Dec 19, 2026',
      'KND-2026-8455',
      'Pending',
      Icons.schedule,
    ),
    (
      'Reforest Amazonia',
      'Nov 28, 2026',
      'KND-2026-7902',
      'Successful',
      Icons.check_circle,
    ),
    (
      'Mobile Maternal Clinics',
      'Nov 14, 2026',
      'KND-2026-7611',
      'Failed',
      Icons.error,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final list = rows.where((r) => filter == 'All' || r.$4 == filter).toList();
    return KindredPage(
      title: 'Contribution history',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        children: [
          const Text(
            'Track your support and transaction receipts',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _metric('\$420', 'Total contributed'),
              _metric('4', 'Causes supported'),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Successful', 'Pending', 'Failed']
                  .map(
                    (x) => pill(
                      x,
                      active: filter == x,
                      onTap: () => setState(() => filter = x),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          ...list.map(
            (r) => Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: const BorderSide(color: line),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFE9F0EA),
                  child: Icon(
                    r.$5,
                    color: r.$4 == 'Failed' ? const Color(0xFFB22A2C) : forest,
                  ),
                ),
                title: Text(
                  r.$1,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${r.$2}\nREF: ${r.$3}',
                  style: const TextStyle(fontSize: 11, color: muted),
                ),
                isThreeLine: true,
                trailing: Text(
                  r.$4,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: r.$4 == 'Failed' ? const Color(0xFFB22A2C) : forest,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _metric(String value, String label) => Expanded(
  child: Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: forest,
        ),
      ),
      Text(label, style: const TextStyle(fontSize: 11, color: muted)),
    ],
  ),
);