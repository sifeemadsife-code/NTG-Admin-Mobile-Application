import 'package:flutter_test/flutter_test.dart';
import 'package:ntg_flutter_viewer/main.dart';

void main() {
  testWidgets('Login screen renders without an overflow', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Login'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
