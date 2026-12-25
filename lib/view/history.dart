import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/contribution_history_vm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<ContributionHistoryViewModel>()..load(),
    child: const _HistoryView(),
  );
}

class _HistoryView extends StatelessWidget {
  const _HistoryView();

  @override
  Widget build(BuildContext context) => Consumer<ContributionHistoryViewModel>(
    builder: (context, viewModel, _) => KindredPage(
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
              _metric(
                '\$${viewModel.totalContributed.toStringAsFixed(0)}',
                'Total contributed',
              ),
              _metric('${viewModel.causesSupported}', 'Causes supported'),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Successful', 'Pending', 'Failed']
                  .map(
                    (filter) => pill(
                      filter,
                      active: viewModel.filter == filter,
                      onTap: () => viewModel.updateFilter(filter),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          if (viewModel.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (viewModel.error != null)
            Text(viewModel.error!, style: const TextStyle(color: muted))
          else
            ...viewModel.filteredContributions.map((contribution) {
              final failed = contribution.status == 'Failed';
              final icon = switch (contribution.status) {
                'Pending' => Icons.schedule,
                'Failed' => Icons.error,
                _ => Icons.check_circle,
              };
              final statusColor = failed ? const Color(0xFFB22A2C) : forest;
              return Card(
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
                    child: Icon(icon, color: statusColor),
                  ),
                  title: Text(
                    contribution.causeTitle,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${contribution.date}\nREF: ${contribution.reference}',
                    style: const TextStyle(fontSize: 11, color: muted),
                  ),
                  isThreeLine: true,
                  trailing: Text(
                    contribution.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    ),
  );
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
