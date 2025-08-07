import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<TextEditingController> _controllers =
      List.generate(7, (index) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(7, (index) => FocusNode());

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 7; i++) {
      _controllers[i].addListener(() {
        if (_controllers[i].text.length == 1 && i < 6) {
          _focusNodes[i+1].requestFocus();
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _generateRandomNumbers() {
    FocusScope.of(context).unfocus();

    setState(() {
      // 첫 번째 숫자: 1~5 랜덤
      _controllers[0].text = (Random().nextInt(5) + 1).toString();
      // 나머지 숫자: 0~9 랜덤
      for (int i = 1; i < 7; i++) {
        _controllers[i].text = Random().nextInt(10).toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('연금복권720+ 번호랜덤생성기'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 첫 줄: [1] 조 (폰트 크게)
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 55,
                  child: TextField(
                    controller: _controllers[0],
                    focusNode: _focusNodes[0],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    readOnly: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(1),
                    ],
                    style: const TextStyle(fontSize: 52),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      counterText: '',
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    '조',
                    style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32), // 줄바꿈 간격
            // 두 번째 줄: [2] [3] [4] [5] [6] [7]
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: SizedBox(
                    width: 45,
                    child: TextField(
                      controller: _controllers[index + 1],
                      focusNode: _focusNodes[index + 1],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      readOnly: true,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(1),
                      ],
                      style: const TextStyle(fontSize: 40),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        counterText: '',
                      ),
                    ),
                  ),
                );
              }),
            ),
            const Spacer(), // 버튼을 맨 아래로 밀기 위해 Spacer 추가
            // 생성 버튼
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _generateRandomNumbers,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black
                ),
                child: const Text(
                  '생성',
                  style: TextStyle(fontSize: 32, color: Colors.yellow),
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}



