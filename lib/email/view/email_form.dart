import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/email_bloc.dart';
import '../bloc/email_event.dart';
import '../bloc/email_state.dart';

class EmailForm extends StatefulWidget {
  const EmailForm({super.key});

  @override
  State<EmailForm> createState() => _EmailFormState();
}

class _EmailFormState extends State<EmailForm> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSubmit(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.read<EmailBloc>().add(const EmailSubmitted());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EmailBloc, EmailState>(
      listenWhen: (prev, curr) => curr is EmailSuccess || curr is EmailFailure,
      listener: (context, state) {
        if (state is EmailSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Email is valid!')));
        } else if (state is EmailFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Column(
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
                context.read<EmailBloc>().add(EmailChanged(value)),
          ),
          const SizedBox(height: 16),
          BlocBuilder<EmailBloc, EmailState>(
            buildWhen: (prev, curr) => prev.isValid != curr.isValid,
            builder: (context, state) {
              final isValid = state.isValid;
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  isValid ? 'Looks good' : 'Please enter a valid email',
                  style: TextStyle(color: isValid ? Colors.green : Colors.red),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          BlocBuilder<EmailBloc, EmailState>(
            builder: (context, state) {
              final isSubmitting = state is EmailSubmitting;
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isSubmitting ? null : () => _onSubmit(context),
                  child: isSubmitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Submit'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
