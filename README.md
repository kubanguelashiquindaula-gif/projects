# Inventario fotografico

Aplicativo Flutter simples para capturar fotos de inventario seguindo a estrutura:

```
/inventario/
  12345/
    12345.jpg
    12345_1.jpg
    12345_2.jpg
```

## Como usar

1. Preencha o numero da etiqueta.
2. Toque em **Foto Etiqueta** para registrar a etiqueta.
3. Toque em **Foto Bem 1** e **Foto Bem 2** para registrar o bem.

As imagens sao salvas localmente no diretorio de documentos do app em
`/inventario/<numero_da_etiqueta>`.

## Dependencias

Este projeto usa:
- `image_picker`
- `path_provider`

Execute `flutter pub get` e rode no Android ou iOS.
