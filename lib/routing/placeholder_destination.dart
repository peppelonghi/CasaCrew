import 'package:flutter/material.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Temporary destination until the app wires a real feature start node.
class PlaceholderDestination {
  static final node = GraphNode(
    path: '/welcome',
    builder: (context, routeContext) => const Scaffold(
      body: Center(child: Text('Casacrew')),
    ),
  );
}
