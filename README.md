# Controle de Gastos Pessoais

Aplicativo Flutter desenvolvido para a avaliação V2 da disciplina. Permite cadastrar, visualizar, editar e excluir transações financeiras (receitas e despesas), com persistência local dos dados.

## 👤 Autora

- **Laura GAMA**

> Trabalho desenvolvido individualmente.

## 📱 Funcionalidades

- **Home:** exibe o saldo atual, total de receitas e total de despesas, calculados a partir das transações cadastradas.
- **Lista de Transações:** exibe todas as transações ordenadas por data (mais recentes primeiro). Permite **editar** e **excluir** cada item.
- **Formulário:** tela única usada tanto para **cadastrar** quanto para **editar** transações. Contém validação de campos obrigatórios e valor maior que zero.

### CRUD implementado

| Operação | Onde |
|---|---|
| **C**reate | Formulário (modo cadastro, via FAB na lista) |
| **R**ead | Lista de transações |
| **U**pdate | Formulário (modo edição, via ícone de lápis) |
| **D**elete | Lista de transações (via ícone de lixeira, com confirmação) |

## 🛠️ Tecnologias

- **Flutter** (widgets Material)
- **Dart**
- **shared_preferences** — persistência local dos dados no dispositivo/navegador

Os dados são armazenados como JSON no armazenamento local. Não há acesso a API nem banco de dados externo.

## 🚀 Como executar

### Pré-requisitos

- Flutter SDK instalado (`flutter --version`)
- Chrome/Edge (para execução web) ou dispositivo/emulador Android/iOS

### Passos

1. Clone ou extraia o projeto:
   ```
   cd v2
   ```

2. Instale as dependências:
   ```
   flutter pub get
   ```

3. Execute no Chrome (recomendado para a apresentação):
   ```
   flutter run -d chrome --web-port=8080
   ```

   > **Importante:** use `--web-port=8080` para manter a mesma origem entre execuções. O `shared_preferences` na web usa o `localStorage` do navegador, que é separado por porta. Sem porta fixa, os dados parecem "sumir" a cada execução.

4. Para simular a visão mobile no Chrome:
   - Pressione `F12` para abrir o DevTools
   - Clique no ícone **Toggle device toolbar** (ou `Ctrl+Shift+M`)
   - Escolha um modelo de celular (ex.: iPhone 12 Pro)

### Executar em dispositivo/emulador

```
flutter run
```

## 📂 Estrutura do projeto

```
lib/
├── main.dart                        # Ponto de entrada e carregamento inicial
├── modelos/
│   └── transacao.dart               # Modelo de dados (com toJson/fromJson)
├── dados/
│   └── transacao_repository.dart    # Persistência via shared_preferences
└── telas/
    ├── home.dart             # Resumo financeiro
    ├── lista.dart            # Lista com CRUD
    └── formulario.dart       # Cadastro e edição
```

## 🔄 Fluxo de navegação

```
Home ──► Lista ──► Formulário (cadastro)
           │
           └───► Formulário (edição)
```

Toda navegação usa `Navigator.push`, e ao retornar de uma tela a anterior é atualizada com `setState`.

## ✅ Requisitos da V2 atendidos

- [x] Construção de telas em Flutter
- [x] CRUD completo de uma entidade (`Transacao`)
- [x] Navegação entre telas funcionando
- [x] Dados persistidos (via `shared_preferences`, sem API ou banco externo)
- [x] Execução em Chrome (visão mobile) ou celular

## 📝 Observações

- Na **primeira execução**, o app inicia com a lista vazia. Cadastre transações para ver os totais na Home.
- Os dados persistem entre sessões no mesmo dispositivo/navegador (respeitando a porta fixa na web).
- Para limpar os dados durante testes no Chrome: DevTools → Application → Local Storage → remover a chave `transacoes_salvas`.