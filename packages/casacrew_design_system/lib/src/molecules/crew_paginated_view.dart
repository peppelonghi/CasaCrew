import 'package:flutter/material.dart';

import '../tokens/casacrew_spacing.dart';

/// Builder for a scrollable child (list, grid, row, custom scroll view)
/// inside [CrewPaginatedView]. Receives an optional [loadMoreFooter] widget
/// when `isLoadingMore` is `true`.
typedef CrewPaginatedBuilder =
    Widget Function(BuildContext context, Widget? loadMoreFooter);

/// Reusable scroll-pagination wrapper for any scrollable layout.
///
/// Internally listens to [ScrollNotification]s, invokes [onLoadMore] when
/// `extentAfter <= loadMoreThreshold` (while `hasMore && !isLoadingMore`),
/// optionally wraps with [RefreshIndicator] when [onRefresh] is provided, and
/// passes a loading footer widget to [builder].
class CrewPaginatedView extends StatefulWidget {
  const CrewPaginatedView({
    super.key,
    required this.hasMore,
    required this.isLoadingMore,
    required this.onLoadMore,
    required this.builder,
    this.onRefresh,
    this.loadMoreThreshold = 200,
    this.loadingIndicator,
  });

  final bool hasMore;
  final bool isLoadingMore;
  final VoidCallback onLoadMore;
  final CrewPaginatedBuilder builder;
  final RefreshCallback? onRefresh;
  final double loadMoreThreshold;
  final Widget? loadingIndicator;

  @override
  State<CrewPaginatedView> createState() => _CrewPaginatedViewState();
}

class _CrewPaginatedViewState extends State<CrewPaginatedView> {
  bool _loadDispatched = false;

  @override
  void didUpdateWidget(covariant CrewPaginatedView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.isLoadingMore || widget.hasMore != oldWidget.hasMore) {
      _loadDispatched = false;
    }
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (!widget.hasMore || widget.isLoadingMore || _loadDispatched) {
      return false;
    }
    if (notification.metrics.maxScrollExtent <= 0) {
      return false;
    }
    if (notification.metrics.extentAfter <= widget.loadMoreThreshold) {
      _loadDispatched = true;
      widget.onLoadMore();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final footer = widget.isLoadingMore
        ? (widget.loadingIndicator ??
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: CasacrewSpacing.kCasacrewSpacingM,
                ),
                child: Center(
                  child: SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ))
        : null;

    Widget content = NotificationListener<ScrollNotification>(
      onNotification: _onScrollNotification,
      child: widget.builder(context, footer),
    );

    if (widget.onRefresh != null) {
      content = RefreshIndicator(
        onRefresh: widget.onRefresh!,
        child: content,
      );
    }
    return content;
  }
}
