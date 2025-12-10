# 🚀 SAVE THE SHIP

## 📋 Descrição
[cite_start]**Save The Ship** é um jogo de estratégia e lógica desenvolvido em Assembly para a arquitetura do Processador ICMC. O jogador assume o papel de um piloto em uma nave espacial colapsando, onde o oxigênio é um recurso escasso. [cite_start]O objetivo é corrigir falhas críticas nos sistemas vitais (Motor, Navegação e Reator) antes que o suprimento de ar acabe.

[cite_start]Além do jogo, este projeto inclui uma **modificação na arquitetura do processador**, implementando uma nova instrução de hardware (`SQR`) no simulador para realizar cálculos de quadratura de forma nativa[cite: 1, 2].

## ⚙️ Funcionalidades
* [cite_start]**Gestão de Recursos:** Sistema de oxigênio que decai com movimentação e erros de cálculo.
* [cite_start]**Renderização Direta:** Manipulação da memória de vídeo para criar interfaces coloridas (Verde, Azul, Vermelho).
* [cite_start]**Puzzles Matemáticos:** Desafios envolvendo aritmética modular, lógica booleana (AND) e exponenciação.
* [cite_start]**Nova Instrução de CPU:** Implementação da instrução `SQR` (Square) no código C do simulador para otimizar cálculos matemáticos[cite: 1, 2].

## 🎮 Como Jogar
* [cite_start]**Objetivo:** Consertar as 3 salas (Motor, Navegação e Reator) antes que o oxigênio chegue a 0.
* **Controles:**
    * [cite_start]`1`, `2`, `3`, `4`: Selecionar salas no Hub.
    * [cite_start]`Teclado Numérico`: Digitar respostas dos puzzles.
    * [cite_start]`Espaço`: Confirmar / Avançar textos.
* **Regras:**
    * [cite_start]Movimento: -1 Oxigênio.
    * [cite_start]Erro na resposta: -3 Oxigênio.
    * [cite_start]Sala "Enfermaria": Perda de tempo (evite!).

## 💻 Como Executar
1.  [cite_start]**Compile o Simulador:** Utilize um compilador GCC para compilar o arquivo `simple_simulator_template.c` incluído neste repositório[cite: 2].
2.  **Carregue o Jogo:** Abra o executável do simulador e carregue o arquivo `SpaceGame2.asm`.
3.  [cite_start]**Monte e Rode:** Clique em "Assemble" e depois em "Run".

## 🖥️ Processador

O arquivo `simple_simulator_template.c` foi modificado para suportar a nova instrução **SQR (Opcode 52)**. [cite_start]Abaixo está a implementação lógica adicionada ao ciclo de *Decode* do simulador[cite: 1, 2]:

```c
/* Trecho adicionado ao simple_simulator_template.c */

case SQR: // Opcode 52
    // Operação: Rx = Ry * Ry

    // 1. Configura as Entradas da ULA (Ambas recebem Ry)
    selM3 = ry;        
    selM4 = ry;        

    // 2. Configura a Operação como Multiplicação (MULT)
    OP = MULT;

    // 3. Guarda o Resultado em Rx
    selM2 = sULA;      
    LoadReg[rx] = 1;   

    // 4. Atualiza as Flags
    selM6 = sULA;
    LoadFR = 1;

    state = STATE_FETCH; // Retorna para busca, sem execução extra
    break;

```

---

## ✒️ Autores

* **Lucas Waldrighi Lima** - 16885286
* **Pedro Augusto Rocha Amaral** - 15579192
* **Pedro Benedito Rondi** - 17097914
* **João Marcelo Abreu dos Santos** - 16876021

---
*Universidade de São Paulo (USP) - Instituto de Ciências Matemáticas e de Computação (ICMC)*