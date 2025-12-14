# 🚀 SAVE THE SHIP

## 📋 Descrição
**Save The Ship** é um jogo de estratégia e lógica desenvolvido em Assembly para a arquitetura do Processador ICMC. O jogador assume o papel de um piloto em uma nave espacial colapsando, onde o oxigênio é um recurso escasso. O objetivo é corrigir falhas críticas nos sistemas antes que o suprimento de ar acabe.

Além do jogo, este projeto inclui uma **modificação na arquitetura do processador**, implementando uma nova instrução de hardware (`SQR`) no simulador, com essa sendo uma função de calcular quadrados.

## ⚙️ Funcionalidades
* **Gestão de Recursos:** Sistema de oxigênio que decai com movimentação e ao errar enquanto resolve os problemas de cada sala.
* **Renderização Direta:** Manipulação da memória de vídeo para criar interfaces coloridas (Verde, Azul, Vermelho).
* **Puzzles Matemáticos:** Desafios envolvendo aritmética modular, lógica booleana (AND) e exponenciação.
* **Nova Instrução de CPU:** Implementação da instrução `SQR` (Square) no código C do simulador para otimizar cálculos matemáticos.

## 🎮 Como Jogar
* **Objetivo:** Consertar as salas antes que o oxigênio chegue a 0.
* **Controles:**
    * `1`, `2`, `3`, `4`: Selecionar salas no Hub.
    * `Teclado Numérico`: Digitar respostas dos puzzles.
    * `Espaço`: Confirmar / Avançar textos.
* **Regras:**
    * Movimento: -1 Oxigênio.
    * Erro na resposta: -3 Oxigênio.

## 💻 Como Executar
1.  **Compile o Simulador:** Utilize um compilador GCC para compilar o arquivo `simple_simulator_template.c` incluído neste repositório.
2.  **Carregue o Jogo:** Abra o executável do simulador e carregue o arquivo `SpaceGame2.asm`.
3.  **Monte e Rode:** Clique em "Assemble" e depois em "Run".

**[CLIQUE AQUI PARA ACESSAR O CÓDIGO DO JOGO (SpaceGame2.asm)](SpaceGame2.asm)**

## 🖥️ Processador

O arquivo `simple_simulator_template.c` foi modificado para suportar a nova instrução **SQR (Opcode 52)**. Abaixo está a implementação lógica adicionada ao ciclo de *Decode* do simulador:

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
Aqui esta o código do processador:
[CLIQUE AQUI PARA ACESSAR O CÓDIGO DO PROCESSADOR (simple_simulator_template.c)](simple_simulator_template.c)<br>

Este arquivo atua como a memória principal (RAM) do nosso Processador ICMC. Ele contém o **código de máquina** (binário) do jogo e de todas as strings, carregado na memória antes da execução. O simulador C lê este arquivo para configurar o estado inicial da memória.<br>
Aqui esta o arquivo que contém o binário:<br>
[CLIQUE AQUI PARA ACESSAR CÓDIGO EM BINÁRIO (cpuram_binario.mif)](cpuram_binario.mif)<br>

Este arquivo contém o código de teste utilizado para verificar a funcionalidade da CPU. Sua função principal é:

* **Validação da Instrução SQR:** Ele inclui instruções para testar se a nova instrução `sqr Rx, Ry` foi implementada corretamente no simulador C, garantindo que o processador calcule a potência quadrada conforme esperado.
* **Teste de Comandos Básicos:** Garante que comandos essenciais (como `loadn` e `outchar`) estejam operacionais no ambiente customizado.<br>
Aqui está o arquivo para testar a cpu:<br>
[CLIQUE AQUI PARA ACESSAR O CPU (TesteCPU_assembly.asm)](TesteCPU_assembly.asm)

---

## 🎥 Demonstração do Projeto
Aqui estão algumas imagens de nosso jogo:
| Menu Inicial | Salas |  tela de vitoria |
|:---:|:---:|:---:|
| **![Tela de Início do Jogo](tela_inicial.jpg)** | **![Visualização das Salas de Desafio](tela_salas.jpg)** | **![Visualização da Tela de Vitória](tela_de_vitoria.jpg)** |

E aqui está um video do nosso jogo explicado:
https://youtu.be/hSAXmcv8NX8?si=5JY9mwwBgooCViuL

E aqui o vídeo do processador explicado:
https://youtu.be/tmlkJEpXubA?si=Ihn8pF2mBsAZwx0R 



---

## ✒️ Autores

* **Lucas Waldrighi Lima** 
* **Pedro Augusto Rocha Amaral** 
* **Pedro Benedito Rondi** 
* **João Marcelo Abreu dos Santos** 

---
*Universidade de São Paulo (USP) - Instituto de Ciências Matemáticas e de Computação (ICMC)*