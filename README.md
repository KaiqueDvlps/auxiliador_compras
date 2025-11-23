# Auxiliador de Compras (Flutter)

Projeto simples em Flutter para lista de compras com **banco local** usando `shared_preferences`.

## Como usar
1. Instale o Flutter: https://flutter.dev (siga as instruções para Windows/Mac/Linux)
2. Extraia este projeto em uma pasta (ex: C:\projetos\auxiliador_compras)
3. Abra no VS Code ou terminal e rode:

```bash
flutter pub get
flutter run
```

Opcional: para rodar no navegador:
```bash
flutter config --enable-web
flutter run -d chrome
```

## O que contém
- `lib/` com telas: Home, Adicionar Item, Histórico (placeholder)
- `shared_preferences` para salvar a lista localmente
