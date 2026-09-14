import 'package:flutter/material.dart';

class RequestDetailScreen extends StatelessWidget {
  final Map<String, String> request;
  final VoidCallback onCancel;

  const RequestDetailScreen({
    super.key,
    required this.request,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final stages = ['Submitted', 'Reviewing', 'Searching', 'Found', 'Completed'];
    final currentStatus = request['status']!;
    final currentStageIndex = stages.indexOf(
      currentStatus == 'Pending' ? 'Submitted' : currentStatus,
    );
    final isCancelled = currentStatus == 'Cancelled';
    final canCancel = currentStatus == 'Pending' || currentStatus == 'Searching';

    return Scaffold(
      appBar: AppBar(
        title: Text(request['id']!),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${request['brand']} ${request['model']}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('Budget: ${request['budget']} MMK', style: TextStyle(color: Colors.grey.shade700)),
            Text('Location: ${request['location']}', style: TextStyle(color: Colors.grey.shade700)),
            const SizedBox(height: 32),

            if (isCancelled)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.cancel_outlined, color: Colors.red),
                    SizedBox(width: 12),
                    Expanded(child: Text('This request has been cancelled.', style: TextStyle(color: Colors.red))),
                  ],
                ),
              )
            else
              ...List.generate(stages.length, (index) {
                final isDone = index <= currentStageIndex;
                final isCurrent = index == currentStageIndex;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDone ? const Color(0xFFD4AF37) : Colors.grey.shade300,
                        ),
                        child: Icon(
                          isDone ? Icons.check : Icons.circle,
                          size: isDone ? 16 : 8,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        stages[index],
                        style: TextStyle(
                          fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                          fontSize: 16,
                          color: isDone ? Colors.black : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              }),

            const Spacer(),

            if (canCancel)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Cancel Request?'),
                        content: const Text('Are you sure you want to cancel this buying request?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('No'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // close dialog
                              onCancel();
                              Navigator.of(context).pop(); // back to My Requests
                            },
                            child: const Text('Yes, Cancel', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red)),
                  child: const Text('Cancel Request'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}