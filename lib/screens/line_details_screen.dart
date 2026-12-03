import 'package:flutter/material.dart';
import '../models/bus_line.dart';

class LineDetailsScreen extends StatelessWidget {
  const LineDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    BusLine? line;
    if (args is BusLine) {
      line = args;
    } else if (args is Map<String, dynamic> && args['line'] is BusLine) {
      line = args['line'] as BusLine;
    }

    if (line == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Line Details')),
        body: const Center(child: Text('No line selected')),
      );
    }

    final parts = line.route.split(' - ');
    final origin = parts.isNotEmpty ? parts.first : line.route;
    final destination = parts.length > 1 ? parts.last : '';

    return Scaffold(
      appBar: AppBar(
        title: Text(line.number),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      line.number,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text('Origin: $origin'),
                    if (destination.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text('Destination: $destination'),
                    ],
                  ],
                ),
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () async {
                final reminder = await Navigator.pushNamed(
                  context,
                  '/schedule',
                  arguments: line,
                );
                if (reminder != null && context.mounted) {
                  Navigator.pop(context, reminder);
                }
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('View Schedules'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}