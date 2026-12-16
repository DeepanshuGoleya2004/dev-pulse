// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';

class GreetingsScreen extends StatefulWidget {
  final Future<void> Function()? onSignOut;
  const GreetingsScreen({super.key, this.onSignOut});

  @override
  State<GreetingsScreen> createState() => _GreetingsScreenState();
}

class _GreetingsScreenState extends State<GreetingsScreen> {
  String? _resultMessage;
  String? _errorMessage;
  final _textEditingController = TextEditingController();

  void _callHello() async {
    try {
      final result = await client.greeting.hello(_textEditingController.text);
      setState(() {
        _errorMessage = null;
        _resultMessage = result.message;
      });
    } catch (e) {
      setState(() {
        _errorMessage = '$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (widget.onSignOut != null) ...[
            const Text('You are connected'),
            ElevatedButton(
              onPressed: widget.onSignOut,
              child: const Text('Sign out'),
            ),
          ],
          const SizedBox(height: 32),
          TextField(
            controller: _textEditingController,
            onSubmitted: (_) => _callHello(),
            decoration: InputDecoration(
              hintText: 'Enter your name',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: _callHello,
                icon: const Icon(Icons.send),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ResultDisplay(
            resultMessage: _resultMessage,
            errorMessage: _errorMessage,
          ),
        ],
      ),
    );
  }
}

class ResultDisplay extends StatelessWidget {
  final String? resultMessage;
  final String? errorMessage;

  const ResultDisplay({super.key, this.resultMessage, this.errorMessage});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    late final String text;
    late final Color backgroundColor;
    late final Color foregroundColor;
    if (errorMessage != null) {
      backgroundColor = colors.errorContainer;
      foregroundColor = colors.onErrorContainer;
      text = errorMessage!;
    } else if (resultMessage != null) {
      backgroundColor = colors.primaryContainer;
      foregroundColor = colors.onPrimaryContainer;
      text = resultMessage!;
    } else {
      backgroundColor = colors.surfaceContainerHighest;
      foregroundColor = colors.onSurfaceVariant;
      text = 'No server response yet.';
    }

    return Container(
      constraints: const BoxConstraints(minHeight: 60),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: backgroundColor,
        shape: OutlineInputBorder(
          borderSide: BorderSide(color: foregroundColor),
        ),
      ),
      child: Center(
        child: Text(text, style: TextStyle(color: foregroundColor)),
      ),
    );
  }
}
