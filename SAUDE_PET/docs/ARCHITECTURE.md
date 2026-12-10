# Arquitetura do Saúde Pet 1.0

## Camadas

- Presentation: páginas e widgets Flutter; estado local por feature.
- Domain: entidades e casos de uso sem dependência de infraestrutura.
- Data: repositórios com implementações local e Supabase.
- Services: notificações locais, armazenamento seguro e cliente de Edge Functions.

## Modo visitante

O app inicia em modo visitante. Perfis e registros são armazenados localmente. Não criar conta não bloqueia consulta de conteúdo educativo nem chat de demonstração/serviço. Antes de sincronizar, pedir consentimento explícito e mesclar dados locais com os dados da conta sem sobrescrever registros existentes silenciosamente.

## Identidade

- Nome: Saúde Pet
- Direção visual: premium, acolhedora e intuitiva.
- Cores: navy #101C2C, teal #20BFA9, fundo #F4F7FA, branco #FFFFFF.
- Layout responsivo, acessível, tipografia clara, alvos de toque amplos.

## Supabase

Tabelas iniciais:
- profiles: id = auth.uid(), display_name, created_at.
- pets: id, owner_id, name, species, breed, sex, birth_date, weight_kg, notes, photo_path, created_at, updated_at.
- health_records: id, owner_id, pet_id, record_type, title, description, observed_at, created_at.
- reminders: id, owner_id, pet_id, title, reminder_type, due_at, completed_at, notes, created_at.

Todas as tabelas expostas têm RLS. Linhas pessoais só podem ser lidas e alteradas quando owner_id = auth.uid(); profiles usa id = auth.uid(). Storage deve usar bucket privado e políticas por prefixo de usuário. Visitantes não gravam dados pessoais no banco.

## Assistente IA

Flutter chama uma Supabase Edge Function. A chave do modelo fica em segredo no servidor. A função deve validar payload, impor limite de tamanho e rate limiting, retornar resposta estruturada com nível de urgência e nunca tratar a saída de IA como diagnóstico. A função ainda não está implementada; exige provedor e chave configurados.

## Privacidade

Coletar apenas dados necessários. Fotos/documentos privados por padrão. Excluir conta deve permitir apagar os registros associados. Definir política de retenção e política de privacidade antes da publicação.
