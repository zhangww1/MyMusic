import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/player_bloc.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MelodyBoxApp());
}

class MelodyBoxApp extends StatelessWidget {
  const MelodyBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PlayerBloc(),
      child: MaterialApp(
        title: 'Melody Box',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.red,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'PingFang SC',
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
