import 'package:material_ui/material_ui.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/model/kindred_cause.dart';

class KindredPage extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;

  const KindredPage({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
          Expanded(child: child),
        ],
      ),
    ),
  );
}

Widget photo(
  String url, {
  double height = 150,
  double? width,
  BorderRadius radius = const BorderRadius.all(Radius.circular(12)),
}) => ClipRRect(
  borderRadius: radius,
  child: Image.network(
    url,
    height: height,
    width: width,
    fit: BoxFit.cover,
    errorBuilder: (_, __, ___) => Container(
      height: height,
      width: width,
      color: const Color(0xFFE3EAE5),
      child: const Icon(Icons.image_not_supported_outlined, color: muted),
    ),
  ),
);

Widget section(String title, {Widget? action}) => Padding(
  padding: const EdgeInsets.only(bottom: 12),
  child: Row(
    children: [
      Expanded(
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Plus Jakarta Sans',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
        ),
      ),
      if (action != null) action,
    ],
  ),
);

Widget pill(String label, {bool active = false, VoidCallback? onTap}) =>
    Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        label: Text(label),
        onPressed: onTap,
        backgroundColor: active ? forest : Colors.white,
        side: BorderSide(color: active ? forest : line),
        labelStyle: TextStyle(
          color: active ? Colors.white : ink,
          fontWeight: FontWeight.w600,
        ),
        shape: const StadiumBorder(),
      ),
    );

Widget primaryButton(String label, VoidCallback onTap, {IconData? icon}) =>
    SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        onPressed: onTap,
        icon: Icon(icon ?? Icons.volunteer_activism_outlined),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        style: FilledButton.styleFrom(
          backgroundColor: forest,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );

class KindredCauseCard extends StatelessWidget {
  final KindredCause cause;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const KindredCauseCard({
    super.key,
    required this.cause,
    required this.onTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: line, width: .7),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              photo(
                cause.image,
                height: 160,
                width: double.infinity,
                radius: BorderRadius.zero,
              ),
              Positioned(
                left: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .95),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    cause.category,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: forest,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: IconButton.filledTonal(
                  onPressed: onFavorite,
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                  icon: Icon(
                    cause.favorite ? Icons.favorite : Icons.favorite_border,
                    color: cause.favorite ? terracotta : ink,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cause.title,
                  style: const TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  cause.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, color: muted),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: cause.progress / 100,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFE9F0EA),
                    color: forest,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '\$${cause.raised}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: forest,
                      ),
                    ),
                    Text(
                      ' of \$${cause.goal}',
                      style: const TextStyle(fontSize: 12, color: muted),
                    ),
                    const Spacer(),
                    Text(
                      '${cause.progress}%',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: forest,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
