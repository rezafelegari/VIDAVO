import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:vidavo/features/login/presentation/widgets/primary_button.dart';
import 'package:vidavo/features/note/domain/entities/note.dart';
import 'package:vidavo/features/note/presentation/bloc/notes_bloc.dart';
import 'package:vidavo/features/note/presentation/widgets/custom_text_form_field.dart';

/// Add note page.
class AddNotePage extends StatefulWidget {
  /// Constructor.
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();

  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Add Note'),
      backgroundColor: const Color(0xFF005B79),
      iconTheme: const IconThemeData(
        color: Colors.white, // change back button color here
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: <Widget>[
            const SizedBox(height: 24),
            CustomTextFormField(
              label: 'Title',
              hintText: 'Enter the title...',
              controller: _titleController,
              validator: (String? value) =>
                  value == null || value.isEmpty ? 'Enter title' : null,
            ),
            const SizedBox(height: 24),
            CustomTextFormField(
              label: 'Message',
              hintText: 'Enter the message...',
              controller: _messageController,
              validator: (String? value) =>
                  value == null || value.isEmpty ? 'Enter message' : null,
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              text: 'Save',
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final Note note = Note(
                    title: _titleController.text,
                    message: _messageController.text,
                  );
                  GetIt.instance<NotesBloc>().add(AddNoteEvent(note));
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    ),
  );
}
