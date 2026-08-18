# BRL Exchange Rate

App em Flutter para consultar a cotação atual e o histórico dos últimos 30 dias de uma moeda estrangeira em relação ao Real (BRL), usando a API da Action Labs.

Levei em torno de 7 horas pra fazer o projeto, não horas seguidas, dei algumas pausas pra pensar, refrescar a mente. Começei lendo a o doc do pedido, grifei o que que achei importante e segui com a estruturação das pastas usando a arquitetura clean, depois o meu método de pensamento foi analisar as requisições, o que elas pediam e o que devolviam, fui estruturando coisas básicas como dio, a questão do token nas requisições, depois fui criando modelos para receber os dados, entidades, data sources, funções para manipular os dados recebidos antes de transformar nas entidades que o app vai usar, logo depois criei repositórios, gerenciamento de estados e por fim a tela e componentes para o usuário consumindo os estados e reagindo a eles.

O jeito que eu costumo trabalhar é montar a idéia com a requisição que recebo e as tecnologias que posso usar, traço um esqueleto e começo a estruturar arquivos simples primeiro pra entender o ambiente que to criando e para ir estruturando o que é pedido. Gosto de cuidar eu mesmo da parte lógica, acabo utilizando ferramentas IA como Claude para criar as interfaces de forma mais rápida que na minha opinião é a parte mais demorada do desenvolvimento, verifico a forma que foi feita a implementação e analiso se a performace ta boa e fazendo ajustes para ficar mais fiel ao resultado esperado.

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