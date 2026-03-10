import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/auth/auth_bloc.dart';
import 'blocs/auth/auth_event.dart';
import 'blocs/auth/auth_state.dart';
import 'blocs/task/task_bloc.dart';

import 'repositories/auth_repository.dart';
import 'repositories/task_repository.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/auth/auth_bloc.dart';
import 'repositories/auth_repository.dart';

import 'blocs/task/task_bloc.dart';
import 'repositories/task_repository.dart';

import 'screens/login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [

        BlocProvider(
          create: (_) => AuthBloc(AuthRepository()),
        ),

        BlocProvider(
          create: (_) => TaskBloc(TaskRepository()),
        ),

      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}