import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../../tokens/casacrew_spacing.dart';
import 'screen_layout.dart';
import 'stream_listener.dart';

class BaseScreen<
  VM extends ScreenViewModel<S, E>,
  S extends UiState<dynamic>,
  E extends UiIntent
>
    extends StatefulWidget {
  final Widget Function(BuildContext context, S state, VM viewModel)? builder;
  final ResponsiveScreenBuilder<S, VM>? responsiveBuilder;
  final ResponsiveScreenBuilder<S, VM>? compactBuilder;
  final ResponsiveScreenBuilder<S, VM>? compactLandscapeBuilder;
  final ResponsiveScreenBuilder<S, VM>? mediumBuilder;
  final ResponsiveScreenBuilder<S, VM>? mediumLandscapeBuilder;
  final ResponsiveScreenBuilder<S, VM>? expandedBuilder;
  final ResponsiveScreenBuilder<S, VM>? expandedLandscapeBuilder;
  final Widget Function(BuildContext context, S state, VM viewModel)?
  loadingBuilder;
  final Function(BuildContext context, UiEffect event)? onEvent;
  final VM? viewModel;
  final PreferredSizeWidget? appBar;
  final PreferredSizeWidget Function(
    BuildContext context,
    S state,
    VM viewModel,
  )?
  appBarBuilder;
  final Widget? floatingActionButton;
  final Widget Function(BuildContext context, VM viewModel)?
  floatingActionButtonBuilder;
  final Widget Function(BuildContext context, S state, VM viewModel)?
  bottomStickyBuilder;
  final Widget? bottomNavigationBar;
  final Widget Function(BuildContext context, VM viewModel)?
  bottomNavigationBarBuilder;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final bool extendBody;
  final EdgeInsets? screenPadding;
  final bool safeAreaTop;
  final bool safeAreaBottom;

  final Widget Function(BuildContext context, Widget child)? backgroundBuilder;

  const BaseScreen({
    super.key,
    this.builder,
    this.responsiveBuilder,
    this.compactBuilder,
    this.compactLandscapeBuilder,
    this.mediumBuilder,
    this.mediumLandscapeBuilder,
    this.expandedBuilder,
    this.expandedLandscapeBuilder,
    this.loadingBuilder,
    this.onEvent,
    this.viewModel,
    this.appBar,
    this.appBarBuilder,
    this.floatingActionButton,
    this.floatingActionButtonBuilder,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.bottomNavigationBarBuilder,
    this.bottomStickyBuilder,
    this.extendBody = false,
    this.screenPadding,
    this.safeAreaTop = true,
    this.safeAreaBottom = true,
    this.backgroundBuilder,
  }) : assert(
         builder != null ||
             responsiveBuilder != null ||
             compactBuilder != null,
         'Provide builder, compactBuilder or responsiveBuilder',
       );

  @override
  State<BaseScreen<VM, S, E>> createState() => _BaseScreenState<VM, S, E>();
}

class _BaseScreenState<
  VM extends ScreenViewModel<S, E>,
  S extends UiState<dynamic>,
  E extends UiIntent
>
    extends State<BaseScreen<VM, S, E>>
    with WidgetsBindingObserver {
  VM? _vm;
  VM get _viewModel => _vm!;
  RouteVisibility? _routeVisibility;
  bool _isRouteVisible = true;
  bool? _wasLastActive;

  @override
  void initState() {
    super.initState();
    debugPrint('[BaseScreen] initState for $VM');
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _setViewModel(widget.viewModel ?? context.watch<VM>());
    final visibility = context.read<RouteVisibility>();
    if (_routeVisibility != visibility) {
      _routeVisibility?.changes.removeListener(_onVisibilityChanged);
      _routeVisibility = visibility;
      visibility.changes.addListener(_onVisibilityChanged);
    }
    _onVisibilityChanged();
  }

  void _setViewModel(VM next) {
    if (identical(_vm, next)) return;
    if (_wasLastActive == true) {
      _vm?.onCommonEvent(const ScreenPaused());
    }
    _vm = next;
    _wasLastActive = null;
  }

  @override
  void dispose() {
    debugPrint('[BaseScreen] dispose for $VM');
    WidgetsBinding.instance.removeObserver(this);
    _routeVisibility?.changes.removeListener(_onVisibilityChanged);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      if (mounted) {
        Navigator.of(context).popUntil((route) => route is! PopupRoute);
      }
    }
    _evaluateLifecycleState();
  }

  void _onVisibilityChanged() {
    if (!mounted) return;
    final visible = _routeVisibility!.isVisible(context);
    if (visible != _isRouteVisible) {
      _isRouteVisible = visible;
      _evaluateLifecycleState();
    } else if (_wasLastActive == null) {
      _evaluateLifecycleState();
    }
  }

  void _evaluateLifecycleState() {
    final isForeground =
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    final currentlyActive = _isRouteVisible && isForeground;
    if (currentlyActive != _wasLastActive) {
      _wasLastActive = currentlyActive;
      if (currentlyActive) {
        _viewModel.onCommonEvent(const ScreenResumed());
      } else {
        _viewModel.onCommonEvent(const ScreenPaused());
      }
    }
  }

  @override
  void didUpdateWidget(covariant BaseScreen<VM, S, E> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _setViewModel(widget.viewModel ?? context.read<VM>());
    _onVisibilityChanged();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<VM>.value(
      value: _viewModel,
      child: Builder(
        builder: (context) {
          return StreamListener<UiEffect>(
            stream: _viewModel.uiEvents,
            onData: (event) {
              casacrewPrint('[BaseScreen] Received event: $event');
              if (event is MessageEvent) {
                _handleMessageEvent(context, event);
              } else if (event is FailureEffect) {
                _handleFailureEffect(context, event);
              } else if (event is NavigationEffect) {
                _handleNavigationEvent(context, event);
              }
              widget.onEvent?.call(context, event);
            },
            child: BlocBuilder<VM, S>(
              bloc: _viewModel,
              builder: (context, state) {
                final scaffold = Scaffold(
                  backgroundColor: widget.backgroundBuilder != null
                      ? Colors.transparent
                      : null,
                  appBar:
                      widget.appBar ??
                      widget.appBarBuilder?.call(context, state, _viewModel),
                  floatingActionButton:
                      widget.floatingActionButton ??
                      widget.floatingActionButtonBuilder?.call(
                        context,
                        _viewModel,
                      ),
                  floatingActionButtonLocation:
                      widget.floatingActionButtonLocation,
                  extendBody: widget.extendBody,
                  bottomNavigationBar:
                      widget.bottomNavigationBar ??
                      widget.bottomNavigationBarBuilder?.call(
                        context,
                        _viewModel,
                      ),
                  body: SafeArea(
                    top: widget.safeAreaTop,
                    bottom: widget.safeAreaBottom && !widget.extendBody,
                    child: Column(
                      children: [
                        Expanded(
                          child: Padding(
                            padding:
                                widget.screenPadding ??
                                const EdgeInsets.all(
                                  CasacrewSpacing.kCasacrewSpacingS,
                                ),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                AbsorbPointer(
                                  absorbing: state.isLoading,
                                  child: _buildResponsiveContent(
                                    context,
                                    state,
                                  ),
                                ),
                                if (state.isLoading)
                                  widget.loadingBuilder?.call(
                                        context,
                                        state,
                                        _viewModel,
                                      ) ??
                                      const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                              ],
                            ),
                          ),
                        ),
                        if (widget.bottomStickyBuilder != null)
                          widget.bottomStickyBuilder!(
                            context,
                            state,
                            _viewModel,
                          ),
                      ],
                    ),
                  ),
                );

                if (widget.backgroundBuilder != null) {
                  return widget.backgroundBuilder!(context, scaffold);
                }
                return scaffold;
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildResponsiveContent(BuildContext context, S state) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final layout = ScreenLayout.fromSize(constraints.biggest);
        return ScreenLayoutScope(
          layout: layout,
          child: Builder(
            builder: (scopedContext) {
              if (widget.responsiveBuilder != null) {
                return widget.responsiveBuilder!(
                  scopedContext,
                  state,
                  _viewModel,
                  layout,
                );
              }
              if (widget.builder != null) {
                return widget.builder!(scopedContext, state, _viewModel);
              }
              final selectedBuilder = _ResponsiveBuilderFactory<S, VM>(
                compactBuilder: widget.compactBuilder,
                compactLandscapeBuilder: widget.compactLandscapeBuilder,
                mediumBuilder: widget.mediumBuilder,
                mediumLandscapeBuilder: widget.mediumLandscapeBuilder,
                expandedBuilder: widget.expandedBuilder,
                expandedLandscapeBuilder: widget.expandedLandscapeBuilder,
              ).resolve(layout);
              return selectedBuilder(scopedContext, state, _viewModel, layout);
            },
          ),
        );
      },
    );
  }

  void _handleMessageEvent(BuildContext context, MessageEvent event) {
    switch (event.message) {
      case ShowSnackBar(
        :final message,
        :final action,
        :final duration,
        :final style,
      ):
        try {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                message.asText(context),
                style: TextStyle(color: _snackBarTextColor(style)),
              ),
              backgroundColor: _snackBarBackground(style, context),
              duration: duration ?? const Duration(seconds: 4),
              action: action != null
                  ? SnackBarAction(
                      label: action.text.asText(context),
                      textColor: _snackBarTextColor(style),
                      onPressed: action.callback,
                    )
                  : null,
            ),
          );
        } catch (e) {
          debugPrint('BaseScreen: Error showing SnackBar: $e');
        }
      case ShowAlert(
        :final title,
        :final description,
        :final ok,
        :final deny,
        :final isDismissible,
      ):
        showDialog(
          context: context,
          barrierDismissible: isDismissible,
          builder: (dialogContext) => AlertDialog(
            title: Text(title.asText(context)),
            content: description != null
                ? Text(description.asText(context))
                : null,
            actions: [
              if (deny != null)
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    deny.callback();
                  },
                  child: Text(deny.text.asText(context)),
                ),
              if (ok != null)
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    ok.callback();
                  },
                  child: Text(ok.text.asText(context)),
                ),
            ],
          ),
        );
      case ShowToast():
        break;
      case ShowCustomDialog(:final builder, :final isDismissible):
        showDialog(
          context: context,
          useRootNavigator: true,
          barrierDismissible: isDismissible,
          builder: builder,
        );
      case ShowCustomBottomSheet(:final builder, :final isDismissible):
        showModalBottomSheet(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          isDismissible: isDismissible,
          enableDrag: isDismissible,
          builder: builder,
        );
      default:
        break;
    }
  }

  /// Traduce un [FailureEffect] in snackbar/dialog: il ViewModel non decide
  /// come mostrare l'errore.
  void _handleFailureEffect(BuildContext context, FailureEffect effect) {
    final error = effect.error;
    if (error is NoInternetConnectionError) {
      _handleMessageEvent(
        context,
        MessageEvent(
          ShowAlert(
            title: ResourceTextUiModel<dynamic>((l10n) => l10n.genericError),
            description: ResourceTextUiModel<dynamic>(
              (l10n) => l10n.noInternetConnection,
            ),
            ok: effect.onRetry != null
                ? ActionModel(
                    text: ResourceTextUiModel<dynamic>((l10n) => l10n.retry),
                    callback: effect.onRetry!,
                  )
                : null,
            deny: ActionModel(
              text: ResourceTextUiModel<dynamic>((l10n) => l10n.cancel),
              callback: effect.onDismissed ?? () {},
            ),
          ),
        ),
      );
      return;
    }
    _handleMessageEvent(
      context,
      MessageEvent(
        ShowSnackBar(
          message: PlainTextUiModel(error.message),
          duration: const Duration(seconds: 2),
          style: SnackBarStyle.error,
        ),
      ),
    );
    _handleMessageEvent(
      context,
      MessageEvent(
        ShowAlert(
          title: ResourceTextUiModel<dynamic>((l10n) => l10n.genericError),
          description: error.code?.isNotEmpty == true
              ? PlainTextUiModel(error.code!)
              : TextUiModel.empty,
          deny: effect.onRetry != null
              ? ActionModel(
                  text: ResourceTextUiModel<dynamic>((l10n) => l10n.cancel),
                  callback: effect.onDismissed ?? () {},
                )
              : null,
          ok: ActionModel(
            text: ResourceTextUiModel<dynamic>(
              (l10n) => effect.onRetry != null ? l10n.retry : l10n.ok,
            ),
            callback: () {
              final onRetry = effect.onRetry;
              if (onRetry != null) {
                onRetry();
                return;
              }
              final onDismissed = effect.onDismissed;
              if (onDismissed != null) {
                onDismissed();
              } else {
                _handleNavigationEvent(context, NavigationEffect.pop());
              }
            },
          ),
        ),
      ),
    );
  }

  Future<void> _handleNavigationEvent(
    BuildContext context,
    NavigationEffect event,
  ) => context.read<NavigationExecutor>().execute(context, event);
}

/// Risolve il builder dalla variante prodotta da [ScreenLayoutFactory].
class _ResponsiveBuilderFactory<S, VM> {
  final ResponsiveScreenBuilder<S, VM>? compactBuilder;
  final ResponsiveScreenBuilder<S, VM>? compactLandscapeBuilder;
  final ResponsiveScreenBuilder<S, VM>? mediumBuilder;
  final ResponsiveScreenBuilder<S, VM>? mediumLandscapeBuilder;
  final ResponsiveScreenBuilder<S, VM>? expandedBuilder;
  final ResponsiveScreenBuilder<S, VM>? expandedLandscapeBuilder;
  const _ResponsiveBuilderFactory({
    required this.compactBuilder,
    required this.compactLandscapeBuilder,
    required this.mediumBuilder,
    required this.mediumLandscapeBuilder,
    required this.expandedBuilder,
    required this.expandedLandscapeBuilder,
  });

  ResponsiveScreenBuilder<S, VM> resolve(ScreenLayout layout) {
    final compact = compactBuilder;
    final compactLandscape = compactLandscapeBuilder ?? compact;
    final medium = mediumBuilder ?? compact;
    final mediumLandscape = mediumLandscapeBuilder ?? mediumBuilder ?? compact;
    final expanded = expandedBuilder ?? medium;
    final expandedLandscape = expandedLandscapeBuilder ?? expanded;

    final builder = switch (layout.type) {
      ScreenLayoutType.compactPortrait => compact,
      ScreenLayoutType.compactLandscape => compactLandscape,
      ScreenLayoutType.mediumPortrait => medium,
      ScreenLayoutType.mediumLandscape => mediumLandscape,
      ScreenLayoutType.expandedPortrait => expanded,
      ScreenLayoutType.expandedLandscape => expandedLandscape,
    };
    assert(builder != null, 'No builder available for ${layout.type}');
    return builder!;
  }

}

Color? _snackBarBackground(SnackBarStyle style, BuildContext context) =>
    switch (style) {
      SnackBarStyle.success => Colors.green,
      SnackBarStyle.warning => Colors.orange,
      SnackBarStyle.error => Theme.of(context).colorScheme.error,
      SnackBarStyle.def => null,
    };

Color? _snackBarTextColor(SnackBarStyle style) =>
    style == SnackBarStyle.def ? null : Colors.white;
