import 'package:flutter/material.dart';
import 'package:casacrew_core/casacrew_core.dart';
import '../state/base_widget_state.dart';

class WidgetLoading<T> extends StatelessWidget {
  final BaseWidgetState<T> widgetState;
  final Widget Function(BuildContext context, T data) content;
  final Widget? loadingWidget;
  final Widget Function(BuildContext context, CasacrewError<dynamic> error)?
  errorBuilder;

  const WidgetLoading({
    super.key,
    required this.widgetState,
    required this.content,
    this.loadingWidget,
    this.errorBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return switch (widgetState) {
      BaseWidgetStateLoading<T>() =>
        loadingWidget ?? const Center(child: CircularProgressIndicator()),
      BaseWidgetStateSuccess<T>(:final data) => content(context, data),
      BaseWidgetStateError<T>(:final error) =>
        errorBuilder?.call(context, error) ??
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    error.message,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
    };
  }
}
