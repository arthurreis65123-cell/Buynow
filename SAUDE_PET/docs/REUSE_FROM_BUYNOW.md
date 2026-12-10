# Auditoria de reaproveitamento do Buynow

Fonte: branch main, pasta `Buynow_V6_5_CLOUD_SUPABASE_RENDER (2)/Buynow_V6_ENTREGAS`.

## Reaproveitável conceitualmente
- Base de Android nativo com Kotlin e Jetpack Compose.
- Material 3, navegação inferior e componentes de formulário.
- Convenções de documentação e organização de build Android.

## Não reaproveitar no domínio Saúde Pet
- Carrinho, checkout, pedidos, produtos, lojas e pagamentos.
- Modelos SQL de marketplace e autenticação customizada.
- Token/auth store e API próprias do Buynow.
- Dados de usuários e quaisquer segredos ou configurações específicas do marketplace.

## Motivo da escolha Flutter

O escopo aprovado requer Android e iOS. O Buynow atual é Android nativo Kotlin/Jetpack Compose; migrar telas para Flutter implica reconstrução da interface, portanto não se deve tratar o código Compose como compartilhável diretamente. Mantemos o Buynow intocado e criamos a aplicação Flutter isolada dentro desta pasta.

A migration SQL é um ponto de partida e ainda precisa ser aplicada e validada em um projeto Supabase real. Revisar o schema antes de produção.
