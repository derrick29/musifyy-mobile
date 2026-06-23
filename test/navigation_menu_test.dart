import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';

void main() {
  testWidgets('studio menu opens Settings from a workflow page', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/builder',
      routes: [
        GoRoute(
          path: '/builder',
          builder: (_, _) =>
              Scaffold(appBar: AppBar(actions: const [StudioMenuButton()])),
        ),
        GoRoute(
          path: '/settings',
          builder: (_, _) => const Scaffold(body: Text('API Settings')),
        ),
        GoRoute(path: '/', builder: (_, _) => const SizedBox()),
        GoRoute(path: '/library', builder: (_, _) => const SizedBox()),
        GoRoute(path: '/lyrics', builder: (_, _) => const SizedBox()),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('API Settings'), findsOneWidget);
  });
}
