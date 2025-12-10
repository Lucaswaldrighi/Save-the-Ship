# 🚀 SAVE THE SHIP

## 📋 Descrição
**Save The Ship** é um jogo de estratégia e lógica desenvolvido em Assembly para a arquitetura do Processador ICMC. O jogador assume o papel de um piloto em uma nave espacial colapsando, onde o oxigênio é um recurso escasso. O objetivo é corrigir falhas críticas nos sistemas vitais (Motor, Navegação e Reator) antes que o suprimento de ar acabe.

Além do jogo, este projeto inclui uma **modificação na arquitetura do processador**, implementando uma nova instrução de hardware (`SQR`) no simulador para realizar cálculos de quadratura de forma nativa[cite: 1, 2].

## ⚙️ Funcionalidades
* **Gestão de Recursos:** Sistema de oxigênio que decai com movimentação e erros de cálculo.
* **Renderização Direta:** Manipulação da memória de vídeo para criar interfaces coloridas (Verde, Azul, Vermelho).
* **Puzzles Matemáticos:** Desafios envolvendo aritmética modular, lógica booleana (AND) e exponenciação.
* **Nova Instrução de CPU:** Implementação da instrução `SQR` (Square) no código C do simulador para otimizar cálculos matemáticos[cite: 1, 2].

## 🎮 Como Jogar
* **Objetivo:** Consertar as 3 salas (Motor, Navegação e Reator) antes que o oxigênio chegue a 0.
* **Controles:**
    * `1`, `2`, `3`, `4`: Selecionar salas no Hub.
    * `Teclado Numérico`: Digitar respostas dos puzzles.
    * `Espaço`: Confirmar / Avançar textos.
* **Regras:**
    * Movimento: -1 Oxigênio.
    * Erro na resposta: -3 Oxigênio.
    * Sala "Enfermaria": Perda de tempo (evite!).

## 💻 Como Executar
1.  **Compile o Simulador:** Utilize um compilador GCC para compilar o arquivo `simple_simulator_template.c` incluído neste repositório[cite: 2].
2.  **Carregue o Jogo:** Abra o executável do simulador e carregue o arquivo `SpaceGame2.asm`.
3.  **Monte e Rode:** Clique em "Assemble" e depois em "Run".

## 🖥️ Processador

O arquivo `simple_simulator_template.c` foi modificado para suportar a nova instrução **SQR (Opcode 52)**. Abaixo está a implementação lógica adicionada ao ciclo de *Decode* do simulador[cite: 1, 2]:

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

* **Lucas Waldrighi Lima** 
* **Pedro Augusto Rocha Amaral** 
* **Pedro Benedito Rondi** 
* **João Marcelo Abreu dos Santos** 

---
*Universidade de São Paulo (USP) - Instituto de Ciências Matemáticas e de Computação (ICMC)*