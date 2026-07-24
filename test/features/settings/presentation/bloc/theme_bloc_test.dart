import 'package:flutter/material.dart';
import 'package:flutter_catalogue_app/features/settings/presentation/bloc/theme_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses the system theme by default', () {
    final bloc = ThemeBloc();
    addTearDown(bloc.close);

    expect(bloc.state.mode, ThemeMode.system);
  });

  test('changes the selected theme through an event', () async {
    final bloc = ThemeBloc();
    addTearDown(bloc.close);

    bloc.add(const ThemeModeChanged(ThemeMode.dark));
    final state = await bloc.stream.first;

    expect(state.mode, ThemeMode.dark);
  });
}
