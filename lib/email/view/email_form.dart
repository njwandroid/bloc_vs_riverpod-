import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/email_controller.dart';

class EmailForm extends ConsumerStatefulWidget {
  const EmailForm({super.key});

  @override
  ConsumerState<EmailForm> createState() => _EmailFormState();
}

class _EmailFormState extends ConsumerState<EmailForm> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSubmit() {
    FocusScope.of(context).unfocus();
    ref.read(emailControllerProvider.notifier).submit();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<EmailState>(emailControllerProvider, (prev, curr) {
      if (curr.status == EmailStatus.success) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Email is valid!')));
      } else if (curr.status == EmailStatus.failure) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(curr.message ?? 'Invalid email')));
      }
    });

    final state = ref.watch(emailControllerProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'you@example.com',
          ),
          keyboardType: TextInputType.emailAddress,
          onChanged: (value) =>
              ref.read(emailControllerProvider.notifier).onChanged(value),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            state.isValid ? 'Looks good' : 'Please enter a valid email',
            style: TextStyle(color: state.isValid ? Colors.green : Colors.red),
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: state.status == EmailStatus.submitting ? null : _onSubmit,
            child: state.status == EmailStatus.submitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Submit'),
          ),
        ),
      ],
    );
  }
}
