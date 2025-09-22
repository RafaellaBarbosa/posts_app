# Posts App

Um aplicativo Flutter simples para exibir posts usando **Flutter BLoC** para gerenciamento de estado e integração com uma API de posts.

## Tecnologias

- Flutter >= 3.0  
- Dart  
- Flutter BLoC (`flutter_bloc`)  
- HTTP/REST API  

## Funcionalidades

- Listagem de posts obtidos via API  
- Gerenciamento de estado com BLoC  
- Estrutura organizada em camadas: `bloc`, `pages` e `services`  

## Estrutura do Projeto

```
posts_app/
│
├── bloc/             # Cubits e estados do BLoC
│   └── post_cubit.dart
├── pages/            # Telas do app
│   └── post.dart
├── services/         # Integração com API
│   └── post_api.dart
├── main.dart         # Ponto de entrada do app
└── pubspec.yaml
```

## Como Rodar

1. Clone o repositório:  
```bash
git clone https://github.com/RafaellaBarbosa/posts_app.git
```

2. Entre na pasta do projeto:  
```bash
cd posts_app
```

3. Instale as dependências:  
```bash
flutter pub get
```

4. Rode o aplicativo:  
```bash
flutter run
```

## Observações

- Certifique-se de que o dispositivo/emulador esteja configurado corretamente.  
- A API usada deve estar disponível e retornar os dados esperados para o funcionamento correto do app.  

## Contato

Desenvolvido por Rafaella Barbosa Costa.

