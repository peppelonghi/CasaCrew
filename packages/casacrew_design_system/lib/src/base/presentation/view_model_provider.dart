import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:casacrew_core/casacrew_core.dart';

/// Creates a route-owned ViewModel and closes it when the route is removed.
class ViewModelProvider<VM extends BaseViewModel<dynamic, dynamic>>
    extends StatelessWidget {
  final VM Function() create;
  final Object? arguments;
  final Widget? child;
  final Widget Function(BuildContext context, VM viewModel)? builder;

  const ViewModelProvider({
    super.key,
    required this.create,
    this.arguments,
    required Widget this.child,
  }) : builder = null;

  const ViewModelProvider.withBuilder({
    super.key,
    required this.create,
    this.arguments,
    required Widget Function(BuildContext context, VM viewModel) this.builder,
  }) : child = null;

  @override
  Widget build(BuildContext context) =>
      BlocProvider<VM>(
        create: (_) => create()..deliverArguments(arguments),
        child: Builder(
          builder: (context) {
            final vm = context.watch<VM>();
            vm.deliverArguments(arguments);
            return builder != null ? builder!(context, vm) : child!;
          },
        ),
      );
}
