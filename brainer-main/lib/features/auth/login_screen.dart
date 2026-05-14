import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:audioplayers/audioplayers.dart';
import '../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _controller = TextEditingController();

  late ConfettiController _confettiController;
  late AudioPlayer _audioPlayer;

  final List<String> rules = [
    "At least 8 characters",
    "One uppercase letter",
    "One lowercase letter",
    "One number",
    "One special character",
  ];

  List<bool> ruleStatus = [false, false, false, false, false];

  bool _played = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
    _audioPlayer = AudioPlayer();
  }

  void validatePassword(String value) async {
    setState(() {
      ruleStatus[0] = value.length >= 8;
      ruleStatus[1] = value.contains(RegExp(r'[A-Z]'));
      ruleStatus[2] = value.contains(RegExp(r'[a-z]'));
      ruleStatus[3] = value.contains(RegExp(r'[0-9]'));
      ruleStatus[4] = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    });

    if (allRulesPassed && !_played) {
      _confettiController.play();

      await _audioPlayer.setReleaseMode(ReleaseMode.stop);
      await _audioPlayer.play(AssetSource('sounds/password_success.mp3'));

      _played = true;
    }

    if (!allRulesPassed) {
      _played = false;
    }
  }

  bool get allRulesPassed => ruleStatus.every((status) => status);

  @override
  void dispose() {
    _confettiController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ListView(
                children: [
                  const SizedBox(height: 30),

                  const Text(
                    "🧠",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 70),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller: _controller,
                    obscureText: true,
                    onChanged: validatePassword,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      labelText: "Create Password",
                    ),
                  ),

                  const SizedBox(height: 20),

                  LinearProgressIndicator(
                    value: ruleStatus.where((e) => e).length / rules.length,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  const SizedBox(height: 20),

                  ...List.generate(
                    rules.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Icon(
                            ruleStatus[index]
                                ? Icons.check_circle
                                : Icons.cancel,
                            color: ruleStatus[index]
                                ? Colors.green
                                : Colors.red,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              rules[index],
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: allRulesPassed ? 6 : 0,
                        backgroundColor: allRulesPassed
                            ? Colors.deepPurple
                            : Colors.grey.shade400,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: allRulesPassed
                          ? () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const HomeScreen(),
                                ),
                              );
                            }
                          : null,
                      child: const Text(
                        "CONFIRM PASSWORD",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned.fill(
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.02,
              numberOfParticles: 120,
              maxBlastForce: 60,
              minBlastForce: 20,
              gravity: 0.25,
              shouldLoop: false,
              colors: const [
                Colors.red,
                Colors.blue,
                Colors.green,
                Colors.orange,
                Colors.purple,
                Colors.yellow,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
