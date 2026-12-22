import 'package:cause_explorer/core/theme/kindred_theme.dart';
import 'package:cause_explorer/core/widgets/kindred_widgets.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/ui/screens/explore.dart';
import 'package:cause_explorer/ui/screens/kindred_screens.dart';
import 'package:cause_explorer/ui/screens/notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../core/function/function.dart' show openCause;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String category = 'All Causes';
  @override
  Widget build(BuildContext context) => KindredPage(
    title: 'Kindred Impact',
    trailing: IconButton(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const NotificationsScreen()),
      ),
      icon: const Icon(Icons.notifications_none),
    ),
    child: ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        const Text(
          'Good morning, Maya',
          style: TextStyle(
            fontFamily: 'Plus Jakarta Sans',
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Small acts of support create lasting change.',
          style: TextStyle(color: muted),
        ),
        const SizedBox(height: 20),
        TextField(
          readOnly: true,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ExploreScreen()),
          ),
          decoration: InputDecoration(
            hintText: 'Search causes, communities, or goals...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: line),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: line),
            ),
          ),
        ),
        const SizedBox(height: 18),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children:
                [
                      'All Causes',
                      'Clean Water',
                      'Education',
                      'Climate',
                      'Healthcare',
                    ]
                    .map(
                      (x) => pill(
                        x,
                        active: category == x,
                        onTap: () => setState(() => category = x),
                      ),
                    )
                    .toList(),
          ),
        ),
        const SizedBox(height: 22),
        section(
          'Featured causes',
          action: TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExploreScreen()),
            ),
            child: const Text('See all'),
          ),
        ),
        ...kindredCauses
            .where((c) => category == 'All Causes' || c.category == category)
            .take(2)
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: KindredCauseCard(
                  cause: c,
                  onTap: () => openCause(context, c),
                  onFavorite: () => setState(() => c.favorite = !c.favorite),
                ),
              ),
            ),
        section('Recently added'),
        ...kindredCauses
            .skip(2)
            .where((c) => category == 'All Causes' || c.category == category)
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: KindredCauseCard(
                  cause: c,
                  onTap: () => openCause(context, c),
                  onFavorite: () => setState(() => c.favorite = !c.favorite),
                ),
              ),
            ),
      ],
    ),
  );
}