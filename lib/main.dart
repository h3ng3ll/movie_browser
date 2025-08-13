import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'src/bloc/movie_liked_bloc/movie_liked_bloc.dart';
import 'src/pages/widgets/movies_tab_bar.dart';

void main() async {
  await dotenv.load(
    fileName: '.env',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MovieLikedBloc()
        ..add(
          MovieLikedEvent.fetch(),
        ),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
          ),
        ),
        home: MoviesTabBar(),
      ),
    );
  }
}
