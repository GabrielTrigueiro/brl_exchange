import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/exchange_rate/presentation/cubit/exchange_rate_cubit.dart';
import 'features/exchange_rate/presentation/pages/home_page.dart';
import 'injection_container.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BRL Exchange',
      theme: buildAppTheme(),
      home: BlocProvider(
        create: (_) => ExchangeRateCubit(getIt()),
        child: const HomePage(),
      ),
    );
  }
}
