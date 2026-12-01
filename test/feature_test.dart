import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab04_magic_8_ball/main.dart';

void main() {
  testWidgets('answers two consecutive questions with different responses', (
    tester,
  ) async {
    await tester.pumpWidget(const BallApp());
    final ask = find.text('Hỏi quả cầu');
    final answers = find.textContaining(
      RegExp('Chắc chắn rồi|Có khả năng|Chưa rõ|Thử hỏi lại|Khó xảy ra'),
    );
    expect(find.text('8'), findsOneWidget);
    await tester.tap(ask);
    await tester.pump();
    final first = tester.widget<Text>(answers).data;
    await tester.tap(ask);
    await tester.pump();
    expect(tester.widget<Text>(answers).data, isNot(first));
  });
}
