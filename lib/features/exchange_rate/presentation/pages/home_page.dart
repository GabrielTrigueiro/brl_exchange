import 'package:brl_exchange/features/exchange_rate/presentation/widget/daily_rate_card.dart';
import 'package:brl_exchange/features/exchange_rate/presentation/widget/rate_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/supported_currencies.dart';
import '../cubit/exchange_rate_cubit.dart';
import '../cubit/exchange_rate_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController? _fieldController;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      context.read<ExchangeRateCubit>().fetchCurrentRate(
        (_fieldController?.text ?? '').trim().toUpperCase(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        bottomNavigationBar: const SafeArea(top: false, child: _Footer()),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const _Header(),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final maxWidth = constraints.maxWidth >= 600
                        ? 480.0
                        : double.infinity;
                    return Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxWidth),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'BRL EXCHANGE RATE',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                const SizedBox(height: AppSpacing.lg),
                                Autocomplete<String>(
                                  optionsBuilder: (textEditingValue) {
                                    final query = textEditingValue.text
                                        .trim()
                                        .toUpperCase();
                                    if (query.isEmpty) {
                                      return const Iterable<String>.empty();
                                    }
                                    return kSupportedCurrencyCodes.where(
                                      (code) => code.startsWith(query),
                                    );
                                  },
                                  onSelected: (selection) {
                                    _fieldController?.text = selection;
                                  },
                                  fieldViewBuilder:
                                      (
                                        context,
                                        textEditingController,
                                        focusNode,
                                        onFieldSubmitted,
                                      ) {
                                        _fieldController =
                                            textEditingController;

                                        return TextFormField(
                                          controller: textEditingController,
                                          focusNode: focusNode,
                                          textInputAction: TextInputAction.done,
                                          onFieldSubmitted: (_) {
                                            onFieldSubmitted();
                                            _submit();
                                          },
                                          textCapitalization:
                                              TextCapitalization.characters,
                                          maxLength: 3,
                                          decoration: const InputDecoration(
                                            labelText:
                                                'Enter the currency code',
                                            counterText: '',
                                          ),
                                          validator: (value) {
                                            final v =
                                                value?.trim().toUpperCase() ??
                                                '';
                                            if (v.length != 3) {
                                              return 'Informe um código de 3 letras (ex: USD)';
                                            }
                                            if (!kSupportedCurrencyCodes
                                                .contains(v)) {
                                              return 'Moeda não reconhecida — escolha uma opção da lista';
                                            }
                                            return null;
                                          },
                                        );
                                      },
                                  optionsViewBuilder:
                                      (context, onSelected, options) {
                                        return Align(
                                          alignment: Alignment.topLeft,
                                          child: Material(
                                            elevation: 4,
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: ConstrainedBox(
                                              constraints: const BoxConstraints(
                                                maxHeight: 220,
                                              ),
                                              child: ListView.separated(
                                                padding: EdgeInsets.zero,
                                                shrinkWrap: true,
                                                itemCount: options.length,
                                                separatorBuilder: (_, __) =>
                                                    const Divider(
                                                      height: 1,
                                                      color: AppColors.divider,
                                                    ),
                                                itemBuilder: (context, index) {
                                                  final option = options
                                                      .elementAt(index);
                                                  return InkWell(
                                                    onTap: () =>
                                                        onSelected(option),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal:
                                                                AppSpacing.md,
                                                            vertical:
                                                                AppSpacing.sm,
                                                          ),
                                                      child: Text(
                                                        option,
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: AppColors
                                                              .textPrimary,
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                ElevatedButton(
                                  onPressed: _submit,
                                  child: const Text('EXCHANGE RESULT'),
                                ),
                                const SizedBox(height: AppSpacing.lg),
                                BlocBuilder<
                                  ExchangeRateCubit,
                                  ExchangeRateState
                                >(
                                  builder: (context, state) => switch (state) {
                                    ExchangeRateInitial() =>
                                      const SizedBox.shrink(),
                                    ExchangeRateLoading() => const Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                    ExchangeRateError(:final message) => Text(
                                      message,
                                      style: TextStyle(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.error,
                                      ),
                                    ),
                                    ExchangeRateLoaded() => _ResultSection(
                                      state: state,
                                    ),
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        0,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/images/fav.svg', width: 32, height: 32),
              const SizedBox(width: AppSpacing.sm),
              Text.rich(
                TextSpan(
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  children: const [
                    TextSpan(text: 'ACTION'),
                    TextSpan(
                      text: 'LABS',
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(height: 1, color: AppColors.divider),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.primary,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: const Text(
        'Copyright 2022 - Action Labs',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _ResultSection extends StatelessWidget {
  final ExchangeRateLoaded state;
  const _ResultSection({required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RateCard(rate: state.current),
        const SizedBox(height: AppSpacing.lg),
        InkWell(
          onTap: () => context.read<ExchangeRateCubit>().toggleHistory(),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'LAST 30 DAYS',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Icon(
                    state.last30Days != null ? Icons.remove : Icons.add,
                    color: AppColors.primary,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Container(height: 2, color: AppColors.primary),
            ],
          ),
        ),
        if (state.isLoadingHistory)
          const Center(child: CircularProgressIndicator()),
        if (state.last30Days != null)
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.last30Days!.length,
            itemBuilder: (context, index) =>
                DailyRateCard(day: state.last30Days![index]),
          ),
      ],
    );
  }
}
