import 'package:flutter/material.dart';

enum ErrorType { noInternet, serverError }

class ErrorScreen extends StatelessWidget {
  final ErrorType type;
  final VoidCallback onRetry;

  const ErrorScreen({super.key, required this.type, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final isNoInternet = type == ErrorType.noInternet;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isNoInternet ? Icons.wifi_off : Icons.error_outline,
                size: 80,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 24),
              Text(
                isNoInternet ? 'No Internet Connection' : 'Something Went Wrong',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                isNoInternet
                    ? 'Please check your Wi-Fi or mobile data and try again.'
                    : 'A temporary error occurred. Please try again.',
                style: TextStyle(color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF071A2B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                ),
                child: Text(isNoInternet ? 'Retry' : 'Try Again'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}