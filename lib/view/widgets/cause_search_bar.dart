import 'package:material_ui/material_ui.dart';

/// Search bar widget for filtering causes by title/description.
class CauseSearchBar extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClearPressed;

  const CauseSearchBar.causeSearchBar({
    super.key,
    this.initialValue = '',
    required this.onChanged,
    this.onClearPressed,
  });

  @override
  State<CauseSearchBar> createState() => _CauseSearchBarState();
}

class _CauseSearchBarState extends State<CauseSearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          hintText: 'Search causes...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: () {
                    _controller.clear();
                    widget.onChanged('');
                    widget.onClearPressed?.call();
                  },
                  child: const Icon(Icons.clear),
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        onChanged: (value) {
          setState(() {});
          widget.onChanged(value);
        },
      ),
    );
  }
}
