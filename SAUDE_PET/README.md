# Saúde Pet — versão 1.0

Aplicativo multiplataforma para Android e iOS, focado em bem-estar animal, acompanhamento de saúde, comportamento, rotina e educação dos tutores.

## Decisão arquitetural

- **Cliente mobile:** Flutter (Dart), com navegação e design system próprios.
- **Backend:** Supabase (Postgres, Auth, Storage e Edge Functions).
- **Modo visitante:** conteúdo e assistente informativo acessíveis sem cadastro; dados do visitante ficam locais no dispositivo.
- **Conta:** sincronização dos perfis de animais e registros pessoais na nuvem.
- **IA:** chamada exclusivamente por Edge Function, sem chave de provedor no aplicativo.

O repositório original Buynow permanece intacto. A implementação do Saúde Pet está isolada na branch `saude-pet-v1`, dentro de `SAUDE_PET/`.

## MVP

1. Explorar conteúdo por espécie.
2. Cadastrar animais localmente como visitante.
3. Perfil de animal com espécie, nome, nascimento aproximado, sexo, peso e observações.
4. Registros de saúde e sintomas relatados.
5. Lembretes de vacinas, medicamentos e consultas.
6. Assistente IA educativo com triagem de sinais de urgência.
7. Conta opcional e sincronização Supabase (após configurar credenciais e políticas).

## Segurança e limites clínicos

O Saúde Pet não realiza diagnóstico, não prescreve medicamentos e não substitui atendimento veterinário. Dificuldade respiratória, colapso, convulsões, sangramento intenso, suspeita de intoxicação, incapacidade de urinar e outros sinais graves devem orientar o usuário a procurar atendimento veterinário emergencial, sem aguardar resposta da IA. Conteúdo específico por espécie deve ser revisado por médico-veterinário.

## Estrutura planejada

- `mobile/`: aplicativo Flutter.
- `supabase/migrations/`: schema e políticas RLS.
- `supabase/functions/pet-assistant/`: proxy de IA (a implementar após configuração de provedor).
- `docs/`: decisões e guias.

## Próximos passos

1. Instalar Flutter SDK e gerar o projeto na pasta `mobile/`.
2. Configurar projeto Supabase e aplicar a migration.
3. Implementar Auth opcional, sincronização e upload privado.
4. Implementar Edge Function e testes de segurança.
5. Testar em dispositivos Android e iOS.

Não há credenciais, chaves de API, projeto Supabase ou build mobile configurados neste commit.
