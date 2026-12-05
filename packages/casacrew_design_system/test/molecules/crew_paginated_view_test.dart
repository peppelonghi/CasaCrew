import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('triggers onLoadMore once near bottom when hasMore is true', (
    tester,
  ) async {
    var loadCalls = 0;

    await tester.pumpWidget(
      wrap(
        CrewPaginatedView(
          hasMore: true,
          isLoadingMore: false,
          onLoadMore: () => loadCalls++,
          builder: (_, footer) => ListView.builder(
            itemCount: 30 + (footer != null ? 1 : 0),
            itemBuilder: (_, index) => index == 30
                ? footer!
                : SizedBox(height: 60, child: Text('Item $index')),
          ),
        ),
      ),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -1500));
    await tester.pump();

    expect(loadCalls, 1);
  });

  testWidgets('does not trigger onLoadMore when isLoadingMore or !hasMore', (
    tester,
  ) async {
    var loadCalls = 0;

    await tester.pumpWidget(
      wrap(
        CrewPaginatedView(
          hasMore: false,
          isLoadingMore: false,
          onLoadMore: () => loadCalls++,
          builder: (_, _) => ListView.builder(
            itemCount: 25,
            itemBuilder: (_, i) => SizedBox(height: 60, child: Text('Item $i')),
          ),
        ),
      ),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -1500));
    await tester.pump();
    expect(loadCalls, 0);

    await tester.pumpWidget(
      wrap(
        CrewPaginatedView(
          hasMore: true,
          isLoadingMore: true,
          onLoadMore: () => loadCalls++,
          builder: (_, footer) => ListView(
            children: [
              for (var i = 0; i < 25; i++)
                SizedBox(height: 60, child: Text('Item $i')),
              ?footer,
            ],
          ),
        ),
      ),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -1500));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(loadCalls, 0);
  });
}
