import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() => runApp(const BallApp());

class BallApp extends StatelessWidget {
  const BallApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Magic 8 Ball',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark(),
    home: const BallScreen(),
  );
}

class BallScreen extends StatefulWidget {
  const BallScreen({super.key});

  @override
  State<BallScreen> createState() => _BallScreenState();
}

class _BallScreenState extends State<BallScreen> {
  static const _answers = [
    'Chắc chắn rồi',
    'Có khả năng',
    'Chưa rõ',
    'Thử hỏi lại',
    'Khó xảy ra',
  ];
  final _random = Random();
  int? _answer;

  void _ask() => setState(() {
    final index = _random.nextInt(_answers.length - (_answer == null ? 0 : 1));
    _answer = _answer != null && index >= _answer! ? index + 1 : index;
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xff151537),
    appBar: AppBar(title: const Text('Magic 8 Ball')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const Text(
              'Nghĩ một câu hỏi Có / Không',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            Semantics(
              label: 'Chạm quả cầu để nhận câu trả lời',
              button: true,
              child: InkWell(
                onTap: _ask,
                customBorder: const CircleBorder(),
                child: SizedBox.square(
                  dimension: 232,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/ball.png',
                        excludeFromSemantics: true,
                      ),
                      SizedBox(
                        width: 94,
                        child: Text(
                          _answer == null ? '8' : _answers[_answer!],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: _answer == null ? 43 : 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            FilledButton(onPressed: _ask, child: const Text('Hỏi quả cầu')),
          ],
        ),
      ),
    ),
  );
}
