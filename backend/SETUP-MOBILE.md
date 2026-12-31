# Estado real do Blocks Surf online

**O jogo publicado ainda não está conectado ao Supabase.** Não há cadastro/login, salas multiplayer, sincronização de jogadores ou ranking mundial funcionando no site neste momento. Este arquivo explica a preparação do backend, não uma integração já concluída.

## Preparar o projeto
1. Abra https://supabase.com/dashboard no navegador.
2. Crie um projeto chamado `blocks-surf`.
3. Abra o SQL Editor e execute o arquivo `backend/supabase-setup.sql`.
4. Em Authentication, habilite Email/Password.
5. Em Edge Functions, publique `supabase/functions/submit-score/index.ts` com o nome `submit-score`.
6. Nas secrets da Edge Function, configure `SERVICE_ROLE_KEY` com a chave secreta do projeto. **Nunca** coloque essa chave no HTML, GitHub ou chat.

## O que falta depois de criar o projeto
O cliente do jogo precisa ser conectado ao Project URL e à chave pública (Publishable/anon). Depois ainda é necessário implementar e testar:
- cadastro, login e recuperação de sessão;
- perfis e inventário sincronizados;
- ranking online filtrado por modo, com atualização a cada 3 horas;
- criar sala e entrar por código aleatório de 6 caracteres;
- salas 1v1, 2v2, 3v3 e 4v4, com até 8 jogadores;
- sincronização real-time de jogadores, equipes, início e fim da partida;
- validação de pontuação no servidor para reduzir trapaças.

A função `submit-score` grava pontuações autenticadas, mas **não prova que a distância foi obtida legitimamente**. Não trate o ranking como resistente a trapaças sem validação de partida no servidor.

## Dados que podem ser usados no cliente
Somente o Project URL e a chave pública Publishable/anon. Não envie a senha do banco nem a chave Secret/service_role.
