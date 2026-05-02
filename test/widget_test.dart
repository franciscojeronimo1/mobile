import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:academia_fitpro/app.dart';

void main() {
  testWidgets('App builds and shows the gym header', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: AcademiaFitProApp()),
    );
    await tester.pump();

    expect(find.text('Academia FitPro'), findsOneWidget);
    expect(find.text('Seus treinos de hoje'), findsOneWidget);
  });
}
