# Configuração do backend Blocks Surf pelo celular

O Supabase pode ser configurado pelo navegador do celular; não precisa instalar CLI nem Docker.

## A. Criar o projeto
1. Entre em https://supabase.com/dashboard.
2. Crie uma organização, se for solicitado.
3. Toque em **New project**.
4. Nome: `blocks-surf`.
5. Crie uma senha forte para o banco e guarde-a em local seguro.
6. Selecione uma região próxima do Brasil e crie o projeto.

## B. Criar as tabelas
1. No projeto, abra **SQL Editor**.
2. Crie uma consulta nova.
3. Abra [supabase-setup.sql](./supabase-setup.sql).
4. Copie todo o SQL e cole no editor.
5. Toque em **Run**. Confirme que a consulta terminou sem erro.

## C. Publicar a função de pontuação sem computador
1. No projeto, abra **Edge Functions**.
2. Escolha **Deploy a new function** e depois **Via Editor**.
3. Dê o nome `submit-score`.
4. Abra [o código da função](../supabase/functions/submit-score/index.ts), copie tudo e cole no editor do Supabase.
5. Toque em **Deploy function**.

## D. Configurar a chave secreta da função
1. No Supabase, abra **Edge Function Secrets**.
2. Adicione uma secret com o nome `SERVICE_ROLE_KEY`.
3. Como valor, use a chave **Secret** do projeto (Settings → API Keys). Se a interface mostrar a chave antiga, é a `service_role`.
4. Salve.

**Nunca** coloque essa chave no HTML, no GitHub ou em mensagens. Ela tem acesso elevado ao banco. O endereço `SUPABASE_URL` é fornecido automaticamente ao ambiente das Edge Functions.

## E. Dados públicos para conectar o jogo
No painel, abra **Connect** ou **Settings → API Keys** e copie:
- Project URL
- Publishable key (ou a chave antiga `anon`)

Esses dois valores são usados pelo site. Não envie senha do banco, Secret key ou `service_role` no chat.

## O que ainda não estará pronto automaticamente
Este backend prepara tabelas e uma função de gravação de pontuação. O jogo ainda precisa ser ligado ao projeto com Project URL e Publishable key; login, ranking online e salas precisam ser integrados e testados no cliente. A função atual valida usuário e limites básicos, mas não impede trapaças por si só. Para um ranking competitivo resistente a fraude, a validação da partida também precisa acontecer no servidor.
