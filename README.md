# Blocks Surf 3D

Jogo endless runner 3D para navegador, otimizado para tela horizontal, usando Three.js.

## Como abrir e jogar
Abra: https://notzadaa-byte.github.io/Blocks-surfs/

No celular, ative a rotação automática e use o aparelho deitado.
- Celular: deslize para esquerda/direita para trocar de faixa, para cima para pular e para baixo para deslizar. Também há botões na tela.
- PC: A/D ou setas para trocar de faixa; Espaço/↑ para pular; ↓ para deslizar; P/Esc para pausar.

## Implementado no protótipo
- Cena 3D com três faixas, trilhos, cenário urbano, trens procedurais, moedas, obstáculos e colisões.
- Controles de toque e teclado, pausa, pontuação e recordes locais.
- Modos Clássico, No Coin, Chão e Lava, Fantasma e Fantasma + No Coin.
- Dez temas de mapa com variação de céu e neblina.
- Cinco skins, loja local com moedas e salvamento dos desbloqueios neste dispositivo.
- Escudo e ímã como power-ups.
- Interface horizontal, menus, HUD e telas de pausa/fim adaptados à paisagem.
- Base de integração Supabase para autenticação, salas privadas e ranking online.

## O que depende de configuração ou arquivos adicionais
- **Contas, salas e ranking online:** precisam de um projeto Supabase próprio, execução do SQL, publicação da Edge Function e inserção no HTML do Project URL e da chave pública. Sem isso, só funcionam os recursos locais. Consulte [backend/SETUP-MOBILE.md](backend/SETUP-MOBILE.md).
- **Multiplayer:** a implementação atual é uma base de salas e transmissão de posição; ainda não é uma partida sincronizada completa nem tem proteção robusta contra trapaças.
- **Personagem original:** o jogo procura `models/player.glb`, mas esse arquivo ainda precisa ser colocado nessa pasta. O modelo informado anteriormente não está publicado no repositório. Para animações articuladas, o modelo precisa ter rig e animações ou ser preparado para isso.
- **Códigos exclusivos do dono e desbloqueio global:** ainda precisam de validação segura no servidor; não devem ser colocados como senhas no código público do navegador.
- Os dez mapas têm temas visuais básicos, não dez cenários 3D exclusivos completos.

Este projeto está em desenvolvimento. Não trate as funções marcadas como dependentes como prontas até que os serviços externos e os arquivos necessários estejam configurados e testados.
