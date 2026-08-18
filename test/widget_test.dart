// Widget tests for the currency search screen (HomePage).
//
// HomePage is mounted with a mocked ExchangeRateRepository, without relying
// on GetIt/setupDependencies() — this keeps the test isolated and means it
// doesn't need network access or dart_define.json to run.

import 'package:brl_exchange/features/exchange_rate/domain/repositories/exchange_rate_repository.dart';
import 'package:brl_exchange/features/exchange_rate/presentation/cubit/exchange_rate_cubit.dart';
import 'package:brl_exchange/features/exchange_rate/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExchangeRateRepository extends Mock
    implements ExchangeRateRepository {}

void main() {
  late MockExchangeRateRepository repository;

  setUp(() => repository = MockExchangeRateRepository());

  Widget buildTestableWidget() {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => ExchangeRateCubit(repository),
        child: const HomePage(),
      ),
    );
  }

  testWidgets('shows the currency search form', (tester) async {
    await tester.pumpWidget(buildTestableWidget());

    expect(find.text('BRL EXCHANGE RATE'), findsOneWidget);
    expect(find.text('Enter the currency code'), findsOneWidget);
    expect(find.text('EXCHANGE RESULT'), findsOneWidget);
  });

  testWidgets(
    'shows a validation error and does not call the API for a code shorter than 3 letters',
    (tester) async {
      await tester.pumpWidget(buildTestableWidget());

      // "ZZ" doesn't match any code in the autocomplete list, so the
      // suggestions overlay never opens — avoids it covering the button
      await tester.enterText(find.byType(TextFormField), 'ZZ');
      await tester.tap(find.text('EXCHANGE RESULT'));
      await tester.pump();

      expect(
        find.text('Informe um código de 3 letras (ex: USD)'),
        findsOneWidget,
      );
      verifyNever(
        () => repository.getCurrentRate(fromSymbol: any(named: 'fromSymbol')),
      );
    },
  );
}
