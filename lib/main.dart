import 'package:flutter/material.dart';
import 'dart:async';

// --- COLOR DEFINITIONS (Your Purple & Blue Scheme) ---
// Define specific colors for high contrast and presentation clarity
const Color _deepViolet = Color(0xFF673AB7); // Primary Accent / Progress Fill
const Color _brightRoyalBlue = Color(
  0xFF2196F3,
); // Secondary Accent / Spinner Color
const Color _lightLavenderTrack = Color(0xFFE1BEE7); // Light Track Background

void main() {
  runApp(const ProgressIndicatorApp());
}

class ProgressIndicatorApp extends StatelessWidget {
  const ProgressIndicatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Progress Indicator Demo',
      // Set the overall theme color to compliment the deep violet
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _deepViolet,
          primary: _deepViolet,
        ),
        useMaterial3: true,
      ),
      home: const ProgressDemoScreen(),
    );
  }
}

class ProgressDemoScreen extends StatefulWidget {
  const ProgressDemoScreen({super.key});

  @override
  State<ProgressDemoScreen> createState() => _ProgressDemoScreenState();
}

class _ProgressDemoScreenState extends State<ProgressDemoScreen> {
  // State variables for managing both loading scenarios
  double _currentProgress = 0.0;
  bool _isIndeterminateLoading = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // --- 1. DETERMINATE MODE FUNCTION ---
  // Simulates a measurable task like a file upload.
  void _startDeterminateTask() {
    // Reset state before starting
    setState(() {
      _currentProgress = 0.0;
      _timer?.cancel();
    });

    // Start a timer to update the progress value
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _currentProgress += 0.01; // Increment progress by 1%

        if (_currentProgress >= 1.0) {
          _currentProgress = 1.0;
          timer.cancel();
        }
      });
    });
  }

  // --- 2. INDETERMINATE MODE FUNCTION ---
  // Simulates an unmeasurable task like an API call.
  void _startIndeterminateTask() {
    setState(() {
      _isIndeterminateLoading = true;
    });

    // Simulate an unknown network delay (3 seconds)
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isIndeterminateLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Indicator Modes Demo'),
        backgroundColor: _deepViolet,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // --- INDETERMINATE MODE (THE SPINNER) ---
              const Text(
                'The Spinner (Unknown Duration)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _brightRoyalBlue,
                ),
              ),
              const SizedBox(height: 16),

              if (_isIndeterminateLoading)
                Center(
                  child: CircularProgressIndicator(
                    // Indeterminate mode (value is null/omitted)
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      _brightRoyalBlue,
                    ),
                    strokeWidth: 6.0,
                  ),
                )
              else
                const Center(
                  child: Text(
                    'Task Ready!',
                    style: TextStyle(
                      color: _brightRoyalBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: _isIndeterminateLoading
                    ? null
                    : _startIndeterminateTask,
                icon: const Icon(Icons.refresh),
                label: Text(
                  _isIndeterminateLoading
                      ? 'Spinning...'
                      : 'Start Spinner Load',
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: _brightRoyalBlue,
                  foregroundColor: Colors.white,
                ),
              ),

              const Divider(
                height: 60,
                thickness: 2,
                color: _lightLavenderTrack,
              ),

              // --- DETERMINATE MODE (THE PROGRESS GAUGE) ---
              const Text(
                'The Progress Gauge (Measurable)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _deepViolet,
                ),
              ),
              const SizedBox(height: 24),

              Center(
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    value: _currentProgress, // Value is provided (0.0 to 1.0)
                    strokeWidth: 8.0,
                    // The track color is the light purple
                    backgroundColor: _lightLavenderTrack,
                    // The progress fill is the deep violet
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      _deepViolet,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              Text(
                '${(_currentProgress * 100).toStringAsFixed(0)}%',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: _deepViolet,
                ),
              ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: _currentProgress >= 1.0
                    ? null
                    : _startDeterminateTask,
                icon: const Icon(Icons.upload_file),
                label: Text(
                  _currentProgress >= 1.0
                      ? 'Upload Complete!'
                      : 'Start Progress Gauge',
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: _deepViolet,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
