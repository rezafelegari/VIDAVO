import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:vidavo/features/note/domain/entities/note.dart';
import 'package:vidavo/features/note/presentation/bloc/notes_bloc.dart';
import 'package:vidavo/features/note/presentation/widgets/empty_list.dart';

import 'add_note_page.dart';

/// Note list page.
class NotesListPage extends StatefulWidget {
  /// Constructor.
  const NotesListPage({super.key});

  @override
  State<NotesListPage> createState() => _NotesListPageState();
}

class _NotesListPageState extends State<NotesListPage> {
  final NotesBloc _notesBloc = GetIt.instance<NotesBloc>()
    ..add(LoadNotesEvent());

  @override
  Widget build(BuildContext context) => BlocProvider<NotesBloc>(
    create: (BuildContext context) => _notesBloc,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Notes'),
        backgroundColor: const Color(0xFF005B79),
        iconTheme: const IconThemeData(
          color: Colors.white, // change back button color here
        ),
      ),
      body: BlocBuilder<NotesBloc, NotesState>(
        builder: (BuildContext context, NotesState state) {
          if (state is NotesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NotesLoaded) {
            if (state.notes.isEmpty) {
              return const EmptyList();
            }
            return ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (BuildContext context, int index) {
                final Note note = state.notes[index];
                return ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.message),
                  leading: const Icon(Icons.notes_rounded),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF005B79),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute<AddNotePage>(builder: (_) => const AddNotePage()),
          );
          _notesBloc.add(LoadNotesEvent());
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    ),
  );
}
