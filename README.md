# AERO — Corredor Orbital

## 1. Descrição

Protótipo educacional de jogo 2D de voo lateral desenvolvido em **Godot 4** (GDScript), no qual o jogador controla um drone espacial desviando de portais orbitais com física de gravidade e impulso em passo fixo, detecção de colisão AABB e contagem de pontuação/recorde da sessão.

> **Transparência de desenvolvimento:** Protótipo original educacional criado **com assistência de inteligência artificial** como demonstração prática de fundamentos de programação de jogos 2D em Godot 4. Não se trata de reconstrução de jogo comercial nem recuperação de projeto anterior.

## 2. Contexto e Objetivo

Construído para demonstrar o ciclo essencial de um jogo 2D em uma cena enxuta e legível: entrada do jogador, atualização física em passo fixo (`_physics_process`), reciclagem de obstáculos fora da tela, detecção de colisões, HUD de pontuação e verificação técnica automatizada em modo `--headless`.

## 3. Funcionalidades Existentes

- **Física de voo em passo fixo:** gravidade constante (`850.0`), impulso vertical (`-325.0`) e deslocamento horizontal contínuo (`190.0`) em viewport `960×540`.
- **Obstáculos e reciclagem:** geração e reciclagem contínua de 4 portais com espaçamento fixo (`300.0`) e vão (`188.0`).
- **Colisões AABB:** detecção contra barreiras superior/inferior dos portais e limites verticais da arena.
- **Pontuação e reinício:** incremento automático de pontos ao cruzar cada portal, preservação do recorde da sessão (`RECORDE`) e reinício imediato após colisão (`SINAL INTERROMPIDO`).
- **Controles multiplataforma:** `Espaço`, `Seta para cima`, clique esquerdo do mouse ou toque em tela.
- **Modo de verificação técnica (`-- --capture`):** execução determinística via linha de comando que grava `user://demo.json` e valida asserções de colisão e reinício.

## 4. Tecnologias Utilizadas

- **Godot Engine 4** (validado em **Godot `4.8.stable.official.6b1d9928d`**, `config_version=5`, renderer `gl_compatibility`)
- **GDScript** (renderização procedural 2D via `_draw()`)
- Recursos visuais originais em PNG (`background.png`, `drone.png`, `gate.png`) e tipografia `Inter` (licença da fonte preservada em `assets/OFL.txt`)

## 5. Estrutura do Projeto

```text
Aero_Orbital/
├── project.godot                   # Configuração Godot 4 (960x540, gl_compatibility)
├── main.tscn                       # Cena principal (Node2D)
├── main.gd                         # Física, entrada, colisões AABB, HUD e --capture
├── main.gd.uid
├── assets/
│   ├── background.png              # Cenário espacial
│   ├── drone.png                   # Sprite do drone
│   ├── gate.png                    # Textura das barreiras dos portais
│   ├── Inter_400Regular.ttf        # Fonte Inter Regular
│   ├── Inter_700Bold.ttf           # Fonte Inter Bold
│   └── OFL.txt                     # Licença da fonte Inter
├── .gitignore
└── README.md
```

## 6. Instruções de Instalação

Requer o **Godot Engine 4** (validado na versão `4.8` estável):

```bash
git clone https://github.com/Sparkszpng/Aero_Orbital.git
cd Aero_Orbital
```

## 7. Instruções de Execução

### Execução gráfica no editor Godot 4
1. Abra o **Godot 4** e importe o arquivo `project.godot`.
2. Abra a cena `main.tscn` e pressione `F5` (ou `F6`).
3. Pressione `Espaço`, `Seta para cima`, clique ou toque para impulsionar o drone e reiniciar após colisões.

### Verificação técnica em linha de comando (`headless`)

```bash
godot_console --headless --path . -- --capture
```

## 8. Demonstrações Reais

Foram capturadas imagens reais renderizadas pela GPU no Godot 4.8 (`960×540`) e uma gravação real de gameplay de 14 segundos (`30 fps`) via Godot Movie Maker demonstrando:
1. Tela inicial (`PRONTO PARA DECOLAR`).
2. Voo, desvio de obstáculos e incremento de pontuação (`PORTAIS 03 | RECORDE 03`).
3. Colisão com tela de encerramento (`SINAL INTERROMPIDO`).
4. Reinício imediato preservando o recorde da sessão (`PORTAIS 00 | RECORDE 03`).

Os arquivos finais em PNG, WebP, MP4 (`1,12 MB`) e GIF otimizado (`3,42 MB`) estão disponíveis no pacote de entrega da V4.1 do portfólio.

## 9. Testes Executados

- **Importação e verificação headless no Godot `4.8.stable`:** executou com sucesso registrando `DEMO: frames=200 score=5 mode=playing` em `user://demo.json` e passando pelas asserções `assert(mode == "lost")` e `assert(mode == "playing" and score == 0 and velocity == IMPULSE)`.
- **Execução gráfica real (`OpenGL 3.3 Core Profile / gl_compatibility`):** renderização validada em `960×540` a `30 fps` (420 frames), confirmando movimento, desvio, pontuação, colisão e reinício mantendo o recorde da sessão.

## 10. Aprendizados Técnicos Documentados

- Implementação de game loop determinístico em `_physics_process` desacoplado da renderização em `_draw()`.
- Detecção de colisões AABB e reciclagem de objetos em memória (object pooling simples com fila de portais).
- Criação de rotina headless determinística (`--capture`) com asserções para verificação técnica reproduzível.

## 11. Limitações

- As alturas dos portais seguem uma lista cíclica fixa (`centers` com 8 valores), sem geração procedural aleatória.
- Protótipo focado na mecânica central: ainda não inclui efeitos sonoros, trilha, menu de pausa nem persistência do recorde em disco entre sessões.
- Desenvolvido com assistência de inteligência artificial para fins de estudo e demonstração técnica.

## 12. Referência ao Portfólio Profissional

- Portfólio de Samuel de Melo Chaves: https://portfolio-samuel-de-melo-chaves.figma.site/
- Perfil GitHub: https://github.com/Sparkszpng
