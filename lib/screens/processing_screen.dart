import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_service.dart';
import 'results_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final String decision;
  const ProcessingScreen({required this.decision, super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to trigger the logic after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ds = Provider.of<DecisionService>(context, listen: false);

      await ds.analyzeDecision(widget.decision);

      if (mounted) {
        if (ds.errorMessage == null) {
          Navigator.pushReplacement(
            context,
            // Ensure this matches the class name in results_screen.dart
            MaterialPageRoute(builder: (_) => const ResultsScreen()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(ds.errorMessage!)),
          );
          Navigator.pop(context);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text("Analyzing your decision..."),
          ],
        ),
      ),
    );
  }
}