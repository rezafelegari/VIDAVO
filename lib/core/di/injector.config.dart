// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:shared_preferences/shared_preferences.dart' as _i4;

import '../../features/form/data/datasources/datasources.dart' as _i9;
import '../../features/form/data/datasources/form_local_data_source.dart'
    as _i5;
import '../../features/form/data/repositories/form_repository_impl.dart' as _i8;
import '../../features/form/domain/repositories/form_repository.dart' as _i11;
import '../../features/form/domain/repositories/repositories.dart' as _i7;
import '../../features/form/domain/usecases/get_form_responses.dart' as _i10;
import '../../features/form/domain/usecases/get_form_schema.dart' as _i12;
import '../../features/form/domain/usecases/save_form_responses.dart' as _i16;
import '../../features/form/domain/usecases/usecases.dart' as _i19;
import '../../features/form/presentation/bloc/form_bloc.dart' as _i18;
import '../../features/note/data/datasources/local_data_source.dart' as _i13;
import '../../features/note/data/repositories/note_repository_impl.dart'
    as _i15;
import '../../features/note/domain/repositories/note_repository.dart' as _i14;
import '../../features/note/domain/usecases/add_note.dart' as _i17;
import '../../features/note/domain/usecases/get_notes.dart' as _i20;
import '../../features/note/domain/usecases/usecases.dart' as _i22;
import '../../features/note/presentation/bloc/notes_bloc.dart' as _i21;
import '../cache/shared_prefs_module.dart' as _i23;
import '../core.dart' as _i6;
import '../db/isar_service.dart' as _i3;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i1.GetIt> $initGetIt({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i3.IsarService>(() => _i3.IsarService());
    await gh.factoryAsync<_i4.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i5.FormLocalDataSource>(
        () => _i5.FormLocalDataSourceImpl(gh<_i6.IsarService>()));
    gh.lazySingleton<_i7.FormRepository>(
        () => _i8.FormRepositoryImpl(gh<_i9.FormLocalDataSource>()));
    gh.factory<_i10.GetFormResponses>(
        () => _i10.GetFormResponses(gh<_i11.FormRepository>()));
    gh.factory<_i12.GetFormSchema>(
        () => _i12.GetFormSchema(gh<_i7.FormRepository>()));
    gh.lazySingleton<_i13.LocalDataSource>(
        () => _i13.LocalDataSourceImpl(gh<_i4.SharedPreferences>()));
    gh.singleton<_i14.NoteRepository>(
        () => _i15.NoteRepositoryImpl(gh<_i13.LocalDataSource>()));
    gh.factory<_i16.SaveFormResponses>(
        () => _i16.SaveFormResponses(gh<_i11.FormRepository>()));
    gh.factory<_i17.AddNote>(() => _i17.AddNote(gh<_i14.NoteRepository>()));
    gh.factory<_i18.FormBloc>(() => _i18.FormBloc(
          getFormSchema: gh<_i19.GetFormSchema>(),
          getFormResponses: gh<_i19.GetFormResponses>(),
          saveFormResponse: gh<_i19.SaveFormResponses>(),
        ));
    gh.factory<_i20.GetNotes>(() => _i20.GetNotes(gh<_i14.NoteRepository>()));
    gh.factory<_i21.NotesBloc>(() => _i21.NotesBloc(
          gh<_i22.AddNote>(),
          gh<_i22.GetNotes>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i23.RegisterModule {}
