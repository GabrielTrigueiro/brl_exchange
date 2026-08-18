# BRL Exchange Rate

App em Flutter para consultar a cotação atual e o histórico dos últimos 30 dias de uma moeda estrangeira em relação ao Real (BRL), usando a API da Action Labs.

## Arquitetura

O projeto segue **Clean Architecture** organizada por *feature*, com as camadas `data`, `domain` e `presentation`, gerenciamento de estado via **Cubit** e injeção de dependência manual via **GetIt** .

```
lib/
├── core/                      # código compartilhado (rede, tema, utils)
├── features/
│   └── exchange_rate/
│       ├── data/              # API, DTOs, implementação do repositório
│       ├── domain/            # entidades, contratos, regras de negócio
│       └── presentation/      # cubit, páginas, widgets
├── injection_container.dart   # registro das dependências (GetIt)
└── main.dart                  # bootstrap do app
```

## Requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (canal stable) com Dart `^3.11.0`
- Uma chave de API válida da Action Labs BRL Exchange API
- Plataformas suportadas neste projeto: **Android**, **iOS** e **Web** (não há suporte configurado para desktop — macOS/Windows/Linux)

## Configuração

1. Instale as dependências:

   ```bash
   flutter pub get
   ```

2. Configure a API key. O app lê a chave em tempo de execução via `--dart-define-from-file`, então ela **não fica hardcoded no código** e **não deve ser commitada**. Copie o arquivo de exemplo e preencha com sua chave:

   ```bash
   cp dart_define.example.json dart_define.json
   ```

   ```json
   {
     "API_KEY": "sua-chave-aqui"
   }
   ```

   > `dart_define.json` já está no `.gitignore` — só o `dart_define.example.json` (com o valor vazio) deve ser versionado.

## Como rodar

### Pelo VS Code

Já existe uma configuração de launch pronta em `.vscode/launch.json` (passa `--dart-define-from-file=dart_define.json` automaticamente). Basta abrir o projeto no VS Code, selecionar o dispositivo/emulador desejado e rodar normalmente (F5).

### Pela linha de comando

```bash
flutter run --dart-define-from-file=dart_define.json
```

Para rodar numa plataforma específica:

```bash
flutter run --dart-define-from-file=dart_define.json -d chrome     # Web
flutter run --dart-define-from-file=dart_define.json -d <device>   # Android/iOS
```

> Se você mudar o `pubspec.yaml` (nova dependência ou asset), um **hot reload não é suficiente** — pare o app e rode de novo (hot restart) para o Flutter reconhecer a mudança.

## Testes

```bash
flutter test
```

Os testes cobrem a lógica de cálculo de variação percentual (`test/close_diff_calculator_test.dart`) e o comportamento do `ExchangeRateCubit` (`test/exchange_rate_cubit_test.dart`, usando `bloc_test` e `mocktail`).