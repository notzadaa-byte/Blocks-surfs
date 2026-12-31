# Blocks Surf 3D

Jogo endless runner 3D para navegador, feito com Three.js e interface adaptável a celular e computador.

## Abrir
https://notzadaa-byte.github.io/Blocks-surfs/

## Controles
- Celular: botões na tela ou gestos — esquerda/direita para trocar de faixa, cima para pular e baixo para deslizar.
- PC: A/D ou setas para trocar de faixa; Espaço/↑ pula; ↓ desliza; P/Esc pausa.

## Implementado no cliente
- Cenário 3D com três faixas, trilhos, cenário urbano, trem procedural, moedas, obstáculos e colisões.
- Modos Clássico, No Coin, Chão e Lava, Fantasma e Fantasma + No Coin.
- Dez temas visuais básicos, cinco skins locais, loja local, moedas, escudo e ímã.
- Recordes locais por modo e replay visual da partida anterior nos modos Fantasma.
- Tela de pausa/fim, teclado, toque e botões móveis.

## Ainda não implementado / depende de serviços ou arquivos externos
- Cadastro/login real, perfis online, salas privadas, multiplayer em tempo real e ranking mundial.
- Códigos secretos seguros e tag DONO validada no servidor.
- O personagem GLB original não está no repositório. O jogo usa um personagem provisório até receber `models/player.glb`.
- O GLB original informado anteriormente não tem esqueleto nem animações; para animações articuladas será necessário rigging.
- Os dez mapas são temas visuais sobre o mesmo cenário-base, não dez mapas 3D completos.
- O trem externo é opcional; se não carregar, usa o trem procedural.

## Backend
Os arquivos em `backend/` e `supabase/` são a base de configuração, mas ainda não estão conectados ao cliente publicado. Consulte `backend/SETUP-MOBILE.md` para o estado e os passos reais. Nunca exponha a chave Secret/service_role no navegador.
