import 'package:flutter_test/flutter_test.dart';

import 'package:cinebox/main.dart';

void main() {
  testWidgets('CineBox splash shows ad-free tagline', (tester) async {
    await tester.pumpWidget(const CineBoxApp());
    expect(find.textContaining('Ad-Free'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
