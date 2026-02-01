import 'package:flutter/material.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _AlertCard(
            type: 'Disease Alert',
            message: 'Leaf Spot detected on Field 1',
            severity: 'high',
            timestamp: '2 hours ago',
          ),
          const SizedBox(height: 12),
          _AlertCard(
            type: 'Irrigation Alert',
            message: 'Field 2 needs watering',
            severity: 'medium',
            timestamp: '4 hours ago',
          ),
          const SizedBox(height: 12),
          _AlertCard(
            type: 'Weather Alert',
            message: 'Heavy rain expected tomorrow',
            severity: 'low',
            timestamp: '6 hours ago',
          ),
          const SizedBox(height: 12),
          _AlertCard(
            type: 'Pest Alert',
            message: 'Armyworms detected on Field 3',
            severity: 'high',
            timestamp: '1 day ago',
          ),
        ],
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final String type;
  final String message;
  final String severity;
  final String timestamp;

  const _AlertCard({
    required this.type,
    required this.message,
    required this.severity,
    required this.timestamp,
  });

  Color _getSeverityColor() {
    switch (severity) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getSeverityColor(),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(message, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(timestamp, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                TextButton(
                  onPressed: () {},
                  child: const Text('View Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
