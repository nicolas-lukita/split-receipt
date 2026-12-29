import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/paper_backdrop.dart';

/// Standard page frame: a title, scrolling content and a pinned bottom bar.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.slivers,
    this.title,
    this.actions,
    this.bottom,
  });

  /// Keeps lines readable on tablets and in landscape.
  static const maxContentWidth = 600.0;

  final List<Widget> slivers;
  final String? title;
  final List<Widget>? actions;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final bottom = this.bottom;

    return Scaffold(
      appBar: AppBar(
        title: title == null ? null : Text(title),
        actions: actions,
      ),
      body: PaperBackdrop(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: Column(
                children: [
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        for (final sliver in slivers)
                          SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            sliver: sliver,
                          ),
                        const SliverToBoxAdapter(child: SizedBox(height: 24)),
                      ],
                    ),
                  ),
                  if (bottom != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                      child: bottom,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
