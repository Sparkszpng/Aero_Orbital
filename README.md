# AERO — Corredor Orbital

Protótipo original educacional em Godot 4, criado com assistência de IA para servir como nova demonstração de um estudo de programação de jogos. Não é uma gravação ou recuperação do projeto antigo de Samuel, nem uma reconstrução de jogo comercial.

## Como executar
1. Descompacte o ZIP.
2. Na Godot 4, importe `project.godot`, abra a cena principal e pressione F6 ou F5.
3. Use Espaço, seta para cima, clique ou toque para impulsionar. Passe pelos portais sem encostar nas barreiras. Depois da colisão, pressione novamente para reiniciar.

## Recursos
- Física de voo com gravidade e impulso; atualização em passo fixo.
- Obstáculos com espaçamento e alturas definidos; reciclagem fora da tela.
- Colisões AABB contra barreiras e limites de altura.
- Pontuação por portal; recorde da sessão.
- Recursos visuais originais e fonte Inter (licença OFL incluída).

## Verificação
`godot --headless --path . -- --capture` registra um replay determinístico em user://demo.json e verifica colisão e reinício. O teste executado em Godot 4.8 obteve 5 pontos em 10 segundos. O GIF foi composto com os estados desse replay e as mesmas imagens e layouts do jogo, pois não havia renderização gráfica disponível. O teste headless não substitui um playtest manual.

## Portfólio
Apresente este protótipo como uma demonstração nova, desenvolvida com assistência de IA. Recomenda-se estudar o código, executar e personalizar o projeto antes de publicar no GitHub. 
