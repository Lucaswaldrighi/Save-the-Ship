; ==============================================================================
; JOGO: SAVE THE SHIP 
; 
; PRODUZIDO POR:
; Pedro Augusto Rocha Amaral - 15579192
; Pedro Benedito Rondi - 17097914
; João Marcelo Abreu dos Santos - 16876021
; Lucas Waldrighi Lima - 16885286
; ==============================================================================

jmp main

; ------------------------------------------------------------------------------
; PARTE 1: STRINGS
; ------------------------------------------------------------------------------

; TELA INICIAL (MENU)
inicialLinha0  : string "########################################"
inicialLinha1  : string "# [ SYSTEM ONLINE ] ------------------ #"
inicialLinha2  : string "#                                      #"
inicialLinha3  : string "#       S A V E   T H E   S H I P      #"
inicialLinha4  : string "#                                      #"
inicialLinha5  : string "#    ------------------------------    #"
inicialLinha6  : string "#                                      #"
inicialLinha7  : string "#               I C M C                #"
inicialLinha8  : string "#             __       __              #"
inicialLinha9  : string "#            |  |  ^  |  |             #"
inicialLinha10 : string "#            |  | | | |  |             #"
inicialLinha11 : string "#            |  | | | |  |             #"
inicialLinha12 : string "#            |  | | | |  |             #"
inicialLinha13 : string "#            |  |_| |_|  |             #"
inicialLinha14 : string "#            |           |             #"
inicialLinha15 : string "#            |___________|             #"
inicialLinha16 : string "#               |  |  |                #"
inicialLinha17 : string "#               V  V  V                #"
inicialLinha18 : string "#               |  |  |                #"
inicialLinha19 : string "#                                      #"
inicialLinha20 : string "#    ------------------------------    #"
inicialLinha21 : string "#                                      #"
inicialLinha22 : string "#        MISSION STATUS:               #"
inicialLinha23 : string "#        WAITING FOR PILOT...          #"
inicialLinha24 : string "#                                      #"
inicialLinha25 : string "#      > PRESS SPACE TO START <        #"
inicialLinha26 : string "#                                      #"
inicialLinha27 : string "# ------------------------- [ v1.0 ] - #"
inicialLinha28 : string "#                                      #"
inicialLinha29 : string "########################################"

; TELA DE HISTORIA
historiaLinha0 : string "########################################"
historiaLinha1 : string "#                                      #"
historiaLinha2 : string "# Em uma galaxia muito distante...     #"
historiaLinha3 : string "# Uma nave comeca a colapsar,          #"
historiaLinha4 : string "# sistemas desregulados e com erros.   #"
historiaLinha5 : string "#                                      #"
historiaLinha6 : string "# O oxigenio se torna limitado, porem  #"
historiaLinha7 : string "# o que sobrou garante o conserto      #"
historiaLinha8 : string "# dos sistemas.                        #"
historiaLinha9 : string "#                                      #"
historiaLinha10: string "# Sua missao consiste em corrigir      #"
historiaLinha11: string "# os sistemas, antes que o oxigenio    #"
historiaLinha12: string "# acabe, e salvar a nave.              #"
historiaLinha13 : string "#                                      #"
historiaLinha14: string "# Cada movimento e erro gasta um pouco #"
historiaLinha15: string "# do oxigenio restante.                #"
historiaLinha16: string "# Escolha os caminhos corretos e nao   #"
historiaLinha17: string "# erre.                                #"
historiaLinha18: string "#                                      #"
historiaLinha19: string "# Boa sorte!                           #"
historiaLinha20: string "#                                      #"
historiaLinha21: string "#                                      #"
historiaLinha22: string "#                                      #"
historiaLinha23: string "#                                      #"
historiaLinha24: string "#                                      #"
historiaLinha25: string "#                                      #"
historiaLinha26: string "#                                      #"
historiaLinha27: string "#       > PRESS SPACE TO PASS <        #"
historiaLinha28: string "#                                      #"
historiaLinha29: string "########################################"

; HUB CENTRAL 
hubScreen0  : string "########################################"
hubScreen1  : string "#                                      #"
hubScreen2  : string "# [ CENTRAL HUB ]      OXYGEN:         #" 
hubScreen3  : string "#                                      #"
hubScreen4  : string "#                                      #" ; Linha 4 (Reactor)
hubScreen5  : string "#                 |                    #"
hubScreen6  : string "#                 |                    #"
hubScreen7  : string "#                ---                   #" ; Linha 7 (Nav/Engine)
hubScreen8  : string "#                 |                    #"
hubScreen9  : string "#                 |                    #"
hubScreen10 : string "#                                      #" ; Linha 10 (Infirmary)
hubScreen11 : string "#                                      #"
hubScreen12 : string "# COMMAND: Digite o ID da sala (1-4)   #"
hubScreen13 : string "#                                      #"
hubScreen14 : string "########################################"

; ROTULOS DAS SALAS
lblReactor  : string "[ 3. REATOR ]"
lblNav      : string "[ 2. NAV ]"
lblEngine   : string "[ 1. MOTOR ]"
lblInfirm   : string "[ 4. ENFER ]"

; --- SALA 1: MOTOR ---
engScreen0  : string "########################################"
engScreen1  : string "#     >>>>> SALA DE MAQUINAS <<<<<     #"
engScreen2  : string "#                                      #"
engScreen3  : string "#  STATUS:                             #" 
engScreen4  : string "#                                      #"
engScreen5  : string "#  CALCULE O TARGET:                   #" 
engScreen6  : string "#                                      #"
engScreen7  : string "#  INPUT TARGET DA PRESSAO:            #"
engScreen8  : string "#                                      #"
engScreen9  : string "########################################"

msgEngStatus : string "Pressao Instavel!" ; Vermelho
msgEngChal   : string "12^2 + 5"          ; Amarelo

; --- SALA 2: NAV ---
navScreen0  : string "########################################"
navScreen1  : string "#     >>>>> LAB DE NAVEGACAO <<<<<     #"
navScreen2  : string "#                                      #"
navScreen3  : string "#  STATUS:                             #" 
navScreen4  : string "#                                      #"
navScreen5  : string "#  LOGICA:                             #" 
navScreen6  : string "#                                      #"
navScreen7  : string "#  INPUT RESULTADO DECIMAL:            #"
navScreen8  : string "#                                      #"
navScreen9  : string "########################################"

msgNavStatus : string "Erro de Logica!"             ; Vermelho
msgNavChal   : string "12 (1100) AND 10 (1010)"     ; Amarelo

; --- SALA 3: REATOR ---
coreScreen0 : string "########################################"
coreScreen1 : string "#     >>>>> REATOR PRINCIPAL <<<<<     #"
coreScreen2 : string "#                                      #"
coreScreen3 : string "#  STATUS:                             #" 
coreScreen4 : string "#                                      #"
coreScreen5 : string "#  CALCULE MOD:                        #" 
coreScreen6 : string "#                                      #"
coreScreen7 : string "#  INPUT X:                            #"
coreScreen8 : string "#                                      #"
coreScreen9 : string "########################################"

msgCoreStatus : string "Erro de Alinhamento!"    ; Vermelho
msgCoreChal   : string "(50 + X) div 7 = 0"      ; Amarelo

; SALA 4 - ENFERMARIA
infScreen0  : string "########################################"
infScreen1  : string "#        >>>>> ENFERMARIA <<<<<        #"
infScreen2  : string "#                                      #"
infScreen3  : string "# ...                                  #"
infScreen4  : string "# Esta escuro e vazio aqui.            #"
infScreen5  : string "#                                      #"
infScreen6  : string "# Voce perdeu tempo.                   #"
infScreen7  : string "# (Press space p/ sair)                #"
infScreen8  : string "########################################"

; MENSAGENS E PROMPTS
msgWin      : string "   VITORIA! SISTEMAS RESTAURADOS!       "
msgLose     : string "   GAME OVER! OXIGENIO ACABOU.          "
msgError    : string "   ERRO DE CALCULO! -3 OXYGEN           "
msgOk       : string "   SUCESSO! SISTEMA ONLINE.             "
msgAlready  : string "   SISTEMA JA ESTA OPERACIONAL.         "

msgContinue : string "   [ APERTE ESPACO PARA VOLTAR ]        "
msgRestart  : string "   [ Y - JOGAR DE NOVO ]  [ N - SAIR ]   "

; ------------------------------------------------------------------------------
; PARTE 2: VARIAVEIS GLOBAIS 
; ------------------------------------------------------------------------------
oxygen: var #1         ; Armazena a quantidade de oxigênio      
room_engine_ok: var #1 ;Flag Booleana (0 = Quebrado, 1 = Consertado)
room_nav_ok: var #1    ;Flag Booleana (0 = Quebrado, 1 = Consertado)  
room_core_ok: var #1   ;Flag Booleana (0 = Quebrado, 1 = Consertado)

; ==============================================================================
; PROGRAMA PRINCIPAL
; ==============================================================================
main:
    ; --- SETUP DA PILHA (STACK POINTER) ---
    ; r0 define o endereço base da pilha 
    ; #6000 é escolhido para ficar longe do código e das variáveis
    
    loadn r0, #6000 
    mov sp, r0      

    ; --- TELA DE INICIO (VERDE)---
    call LimpaTela
    
    loadn r0, #0                ; Posição inicial na tela               
    loadn r1, #inicialLinha0    ; Endereço da primeira string (ponteiro)  
    loadn r2, #30               ; Quantidade de linhas para imprimir      
    call ImprimeBlocoVerde      ; Chamada de função de video

    call WaitUserSpace          

    ; --- TELA DE HISTORIA (AZUL) ---
    call LimpaTela
    
    loadn r0, #0                ; Posição inicial na tela 
    loadn r1, #historiaLinha0   ; Endereço da primeira string (ponteiro)  
    loadn r2, #30               ; Quantidade de linhas para imprimir      
    call ImprimeBlocoAzul       ; Chamada de função de video

    call WaitUserSpace          

    ;--- INICIALIZACAO DAS VARIAVEIS ---
    loadn r0, #20
    store oxygen, r0  ; Define Oxigênio inicial = 20
    loadn r0, #0
    store room_engine_ok, r0  ; Reseta status das salas para 0 
    store room_nav_ok, r0
    store room_core_ok, r0
    
    jmp HubLoop

; ==============================================================================
; LOOP DO HUB (CENTRAL DE COMANDO)
; ==============================================================================
HubLoop:
    
    call VerificaFimDeJogo ; Checa condições de vitória/derrota a cada frame
    
    call LimpaTela
    
    ; Desenha a estrutura do Hub (Branco)
    loadn r0, #0            ; Posição inicial na tela
    loadn r1, #hubScreen0   ; Endereço da primeira string (ponteiro)
    loadn r2, #15           ; Quantidade de linhas para imprimir 
    call ImprimeBlocoSeguro ; Chamada de função de video
    
    ; Lógica de cores dos nomes das salas
    call DesenharRotulosHub
    
    ; Imprime Valor do Oxigênio
    loadn r0, #111  ;Posição na tela (111)
    load r1, oxygen ;Valor inteiro a ser convertido
    call ImprimeInt
    
    ; Leitura de Comando
    call LerInputChar
    
    ; Comparação de Input
    loadn r1, #'1'
    cmp r0, r1
    jeq GotoMotor ; Se r0 == '1', pula para Motor
    
    loadn r1, #'2'
    cmp r0, r1
    jeq GoToNavegacao ; Se r0 == '2', pula para Navegação
    
    loadn r1, #'3'
    cmp r0, r1
    jeq GoToReator ; Se r0 == '3', pula para Reator
    
    loadn r1, #'4'
    cmp r0, r1
    jeq GoToEnfermaria ; Se r0 == '4', pula para Enfermaria
    
    jmp HubLoop

; --- LOGICA PARA COLORIR O HUB ---

; A logica aqui segue: Configura Cor -> Pula para FinalizarPintura -> Imprime

DesenharRotulosHub:
    push r0
    push r1
    push r2
    push r3 
    push r4 
    push r5 
    
    loadn r4, #2304 ; Vermelho
    loadn r5, #512  ; Verde

    ; -- LOGICA DO REATOR --
    loadn r0, #173         ; Posição centralizada no video     
    loadn r1, #lblReactor  ; String "[ 3. REATOR ]"
    load r3, room_core_ok  ; Carrega status (0 ou 1)
    loadn r2, #0
    cmp r3, r2             ; Se status == 0
    jeq ColorRed1          ; Pula para carregar Vermelho
    mov r2, r5             ; Senão, carrega Verde
    jmp FinalizarPinturaReator ; Pula para imprimir Reator
ColorRed1:
    mov r2, r4    ; Carrega Vermelho
FinalizarPinturaReator: ; executa o print do REATOR
    call ImprimeStrPos

    ; -- LOGICA NAV (SEGUE A MESMA DO REATOR)  --
    loadn r0, #282       
    loadn r1, #lblNav
    load r3, room_nav_ok
    loadn r2, #0
    cmp r3, r2
    jeq ColorRed2
    mov r2, r5
    jmp FinalizarPinturaNav ; Pula para imprimir Nav
ColorRed2:
    mov r2, r4
FinalizarPinturaNav: ;executa o print da NAV
    call ImprimeStrPos

    ; -- LOGICA MOTOR (SEGUE A MESMA DO REATOR) --
    loadn r0, #305        
    loadn r1, #lblEngine
    load r3, room_engine_ok
    loadn r2, #0
    cmp r3, r2
    jeq ColorRed3
    mov r2, r5
    jmp FinalizarPinturaMotor ; Pula para imprimir Motor
ColorRed3:
    mov r2, r4
FinalizarPinturaMotor:        ; executa o print do MOTOR
    call ImprimeStrPos

    ; -- ENFERMARIA (SEMPRE SERÁ VERMELHA) --
    loadn r0, #413
    loadn r1, #lblInfirm
    mov r2, r4 ; Força r2 = Vermelho direto
    call ImprimeStrPos

    pop r5
    pop r4
    pop r3
    pop r2
    pop r1
    pop r0
    rts

; LÓGICA DAS SALAS (Ex: GotoMotor)
; FLUXO:
;   1. Desconta movimento (oxigênio).
;   2. Verifica se já não foi feito.
;   3. Desenha tela e textos.
;   4. Lê número digitado pelo usuário.
;   5. Compara resposta.


GotoMotor:

    ; reduz oxigenio e verifica se perdeu por causa disso
    call ReduzOxigenioMovimento
    call VerificaFimDeJogo
    
    ; Verifica se ja completou 
    load r0, room_engine_ok
    loadn r1, #1
    cmp r0, r1
    jeq SalaConcluida
    
    call LimpaTela
    
    ; Imprime Interface Base (BRANCA)
    loadn r0, #0
    loadn r1, #engScreen0
    loadn r2, #10
    call ImprimeBlocoSeguro
    
    ; Imprime Status (Com cor definida em r2 = vermelho)
    loadn r2, #2304         
    loadn r0, #131          
    loadn r1, #msgEngStatus
    call ImprimeStringUnica
    
    ; Imprime Desafio
    loadn r2, #2816 ; Amarelo (Vermelho + Verde)        
    loadn r0, #221          
    loadn r1, #msgEngChal
    call ImprimeStringUnica
    
    ; --- LEITURA DE NÚMERO ---
    ; r5: Define onde o cursor vai escrever o número na tela
    loadn r5, #308
    call LerEntradaNumerica ; Retorno: r0 contém o valor numérico digitado
    
    ; Validação da Resposta
    loadn r1, #149 ; Resposta correta (12^2 + 5 = 144 + 5)
    cmp r0, r1 ;compara resposta do usuario com a correta 
    jeq MotorConsertado ;se (r0 == r1)
    
    call PenalidadeOxigenio ; Se (r0 != r1)
    jmp HubLoop

MotorConsertado:
    loadn r0, #1
    store room_engine_ok, r0 ;define flag 1 (ok)
    call ExibirMensagemSucesso ;mostra ao usario que acertou
    jmp HubLoop ;volta ao hub

GoToNavegacao:
    
    ; reduz oxigenio e verifica se perdeu por causa disso
    call ReduzOxigenioMovimento
    call VerificaFimDeJogo
    
    ;Verifica se ja completou
    load r0, room_nav_ok
    loadn r1, #1
    cmp r0, r1
    jeq SalaConcluida

    call LimpaTela
    
    ; Imprime Interface Base (BRANCA)
    loadn r0, #0
    loadn r1, #navScreen0
    loadn r2, #10
    call ImprimeBlocoSeguro
    
    ; Imprime Status (Com cor definida em r2 = vermelho)
    loadn r2, #2304
    loadn r0, #131
    loadn r1, #msgNavStatus
    call ImprimeStringUnica
    
    ; Imprime Desafio
    loadn r2, #2816 ; Amarelo (Vermelho + Verde)  
    loadn r0, #211
    loadn r1, #msgNavChal
    call ImprimeStringUnica
    
    ; --- LEITURA DE NÚMERO ---
    ; r5: Define onde o cursor vai escrever o número na tela
    loadn r5, #308
    call LerEntradaNumerica  ; Retorno: r0 contém o valor numérico digitado
    
    ; Validação da Resposta
    loadn r1, #8 ;Resposta correta (8)
    cmp r0, r1 ;compara resposta do usuario com a correta
    jeq NavegacaoConsertada ;se (r0 == r1)
    
    call PenalidadeOxigenio ; Se (r0 != r1)
    jmp HubLoop ;volta ao hub

NavegacaoConsertada:
    loadn r0, #1 
    store room_nav_ok, r0 ;define flag 1(ok)
    call ExibirMensagemSucesso ;mostra ao usario que acertou
    jmp HubLoop ;volta ao hub

GoToReator:
    ; reduz oxigenio e verifica se perdeu por causa disso
    call ReduzOxigenioMovimento
    call VerificaFimDeJogo
    
    ;Verifica se ja completou
    load r0, room_core_ok
    loadn r1, #1
    cmp r0, r1
    jeq SalaConcluida

    call LimpaTela
    
    ; Imprime Interface Base (BRANCA)
    loadn r0, #0             
    loadn r1, #coreScreen0
    loadn r2, #10
    call ImprimeBlocoSeguro
    
    ; Imprime Status (Com cor definida em r2 = vermelho)
    loadn r2, #2304  ; Amarelo (Vermelho + Verde)
    loadn r0, #131
    loadn r1, #msgCoreStatus
    call ImprimeStringUnica
    
    ; Imprime Desafio
    loadn r2, #2816
    loadn r0, #216
    loadn r1, #msgCoreChal
    call ImprimeStringUnica
    
    ; --- LEITURA DE NÚMERO ---
    ; r5: Define onde o cursor vai escrever o número na tela
    loadn r5, #292
    call LerEntradaNumerica ; Retorno: r0 contém o valor numérico digitado
    
    ; Validação da Resposta
    loadn r1, #6  ;Resposta correta (6)
    cmp r0, r1    ;compara resposta do usuario com a correta
    jeq ReatorConsertado ;se (r0 == r1)
    
    call PenalidadeOxigenio ; Se (r0 != r1)
    jmp HubLoop ;volta ao hub

ReatorConsertado:
    loadn r0, #1   
    store room_core_ok, r0     ;define flag 1(ok)
    call ExibirMensagemSucesso ;mostra ao usario que acertou
    jmp HubLoop ;volta ao hub

GoToEnfermaria:

    ; reduz oxigenio e verifica se perdeu por causa disso
    call ReduzOxigenioMovimento
    call VerificaFimDeJogo
    
    call LimpaTela
    
    loadn r0, #0          ; Posição inicial na tela 
    loadn r1, #infScreen0 ; Endereço da primeira string (ponteiro)  
    loadn r2, #9          ; Quantidade de linhas para imprimir
    call ImprimeBlocoSeguro ; Chamada de função de video
    
    call LerInputChar
    call ReduzOxigenioMovimento ;penaliza o movimento 
    jmp HubLoop ;volta hub 

; ==============================================================================
; FUNCOES DE SISTEMA E FEEDBACK 
; ==============================================================================

VerificaFimDeJogo:
    load r0, oxygen ; r0 = oxigenio
    loadn r1, #0 ; r1 = 0
    
    cmp r0, r1 ; commpara os dois 
    jeq FimDeJogoDerrota ; se (r0 == r1)
    jle FimDeJogoDerrota ; se (r0 <= r1 )
    
    load r0, room_engine_ok ; r0 = flag motor
    load r1, room_nav_ok ; r1 = flag navegacao
    add r0, r0, r1 ; r0 = r1 + r0 
    load r1, room_core_ok ; r1 = flag reator
    add r0, r0, r1 ; r0 = r1 + r0
    loadn r1, #3 ; r1 = 3;
    cmp r0, r1 ; comparar r0 e r1 
    jeq FimDeJogoVitoria ; se (r0 == r1)
    
    rts

ReduzOxigenioMovimento: ;reduz oxigenio pelo movimento (oxigenio -1)
    load r0, oxygen ; r0 = oxigenio
    loadn r1, #1 ; r1 = 1
    sub r0, r0, r1 ; r0 = r0 - 1
    store oxygen, r0 ; valor de r0 vira o novo valor da variavel oxigenio 
    rts

PenalidadeOxigenio: ;penalidade quando erra (oxigenio - 3)
    load r0, oxygen ; r0 = oxigenio
    loadn r1, #3 ; r1 = 3
    sub r0, r0, r1 ; r0 = r0 - r1;
    store oxygen, r0 ; valor de r0 vira o novo valor da variavel oxigenio 
    
    call VerificaFimDeJogo ; verifica se perdeu

    call LimpaTela
    
    loadn r0, #400      ;posicao inicial na tela
    loadn r1, #msgError ;endereco da string (ponteiro)
    loadn r2, #2304     ;cor definida: vermelho
    call ImprimeStringUnica ;imprime a unica string
    
    loadn r0, #480         ;posicao inicial na tela 
    loadn r1, #msgContinue ;endereco da string 
    loadn r2, #0           ;cor definida: branca
    call ImprimeStringUnica ;imprime a unica string
    
    call WaitUserSpace    ;espera o espaco do usuario para concluir 
    rts

SalaConcluida:   ;inidca que a sala foi "vencida"
    call LimpaTela
    
    loadn r0, #400       ;posicao inicial na tela
    loadn r1, #msgAlready ;endereco da string (ponteiro)
    loadn r2, #512        ;definida a cor verde
    call ImprimeStringUnica ;inprime a string unica 
    
    loadn r0, #480         ;posicao inicial na tela
    loadn r1, #msgContinue ;endereco da string (ponteiro)
    loadn r2, #0           ;define cor branca
    call ImprimeStringUnica ;imprime a string unica
    
    call WaitUserSpace      ;espera o espaco do usuario
    jmp HubLoop             ;vai para o hub 
  
ExibirMensagemSucesso:   ;exibe quando tem algum sucesso nas salas
    call LimpaTela
    
    loadn r0, #400    ;posicao inicial na tela 
    loadn r1, #msgOk  ;endereco da string (ponteiro)
    loadn r2, #512    ;define a cor verde 
    call ImprimeStringUnica ;imprime a string
    
    loadn r0, #480         ;posicao inicial na tela
    loadn r1, #msgContinue ;endereco da string 
    loadn r2, #0           ;define a cor branca
    call ImprimeStringUnica ;imprime a string 
    
    call WaitUserSpace ;espera pelo o espaco do usuario
    rts ;retorna 

FimDeJogoDerrota: ;mensagem de derrota do jogo
    call LimpaTela
    
    loadn r0, #400     ;posicao na tela 
    loadn r1, #msgLose ;endereco da string (ponteiro)
    loadn r2, #2304    ;define a cor vermelho
    call ImprimeStringUnica ;imprime a string
    
    loadn r0, #480       ;posicao na tela 
    loadn r1, #msgRestart ;endereco da string (ponteiro)
    loadn r2, #0          ;define a cor branca
    call ImprimeStringUnica ;imprime a string
    
    call InputReiniciarOuSair  ;da a opcao de recomecar o jogo ou terminar 
    jmp main ;vai para o main 

FimDeJogoVitoria: ;mensagem de vitoria do jogo
    call LimpaTela
    
    loadn r0, #400    ;posicao na tela 
    loadn r1, #msgWin ;endereco da string (ponteiro)
    loadn r2, #512    ;define cor verde 
    call ImprimeStringUnica ;imprime a string
     
    loadn r0, #480       ;posicao na tela 
    loadn r1, #msgRestart ;endereco da string 
    loadn r2, #0          ;define cor branca
    call ImprimeStringUnica ;imprime a string 
    
    call InputReiniciarOuSair ; da a opcao de recomecar o jogo ou termina r
    jmp main

; ==============================================================================
; FUNCOES DE VIDEO E INPUT
; ==============================================================================

ImprimeBlocoSeguro: ;imprimir um bloco de strings (tela)

; REGISTRADORES:
;   r0: (Input/Var) Posição atual do cursor na tela.
;   r1: (Input/Var) Endereço de memória da string atual.
;   r2: (Input/Var) Contador de linhas restantes.
;   r3: (Temp) Caractere lido da memória.
;   r4: (Const) Comparador de fim de string (\0).
;   r5: (Temp) Backup da posição inicial da linha para pular para a próxima.
;   r6: (Input) Offset de Cor (0=Branco, 512=Verde, etc).
; ------------------------------------------------------------------------------

    push r0
    push r1
    push r2 
    push r3 
    push r4 
    push r5 
    push r6 

    loadn r4, #0 
    loadn r6, #0 

LoopLinhasBloco:
    mov r5, r0 

LoopCharBloco:
    loadi r3, r1
    cmp r3, r4
    jeq FimLinhaBloco 
    
    add r3, r3, r6    
    outchar r3, r0    
    inc r0
    inc r1
    jmp LoopCharBloco

FimLinhaBloco:
    inc r1            
    loadn r3, #40
    add r0, r5, r3
    
    dec r2            
    jz LoopFimBloco
    jmp LoopLinhasBloco

LoopFimBloco:
    pop r6
    pop r5
    pop r4
    pop r3
    pop r2
    pop r1
    pop r0
    rts

ImprimeBlocoVerde: ;igual a anterior, porem as strings serao verdes
    push r0
    push r1
    push r2 
    push r3 
    push r4 
    push r5 
    push r6 

    loadn r4, #0
    loadn r6, #512 ; COR VERDE 

LoopLinhasVerde:
    mov r5, r0 

LoopCharVerde:
    loadi r3, r1
    cmp r3, r4
    jeq FimLinhaVerde 
    
    add r3, r3, r6    
    outchar r3, r0    
    inc r0
    inc r1
    jmp LoopCharVerde

FimLinhaVerde:
    inc r1            
    loadn r3, #40
    add r0, r5, r3
    
    dec r2            
    jz LoopFimVerde
    jmp LoopLinhasVerde

LoopFimVerde:
    pop r6
    pop r5
    pop r4
    pop r3
    pop r2
    pop r1
    pop r0
    rts
    
ImprimeBlocoAzul: ;igual a anterior, porem as strings serao azuis
    push r0
    push r1
    push r2 
    push r3 
    push r4 
    push r5 
    push r6 

    loadn r4, #0
    loadn r6, #3072 ; COR AZUL

LoopLinhasAzul:
    mov r5, r0 

LoopCharAzul:
    loadi r3, r1
    cmp r3, r4
    jeq FimLinhaAzul 
    
    add r3, r3, r6    
    outchar r3, r0    
    inc r0
    inc r1
    jmp LoopCharAzul

FimLinhaAzul:
    inc r1            
    loadn r3, #40
    add r0, r5, r3
    
    dec r2            
    jz LoopFimAzul
    jmp LoopLinhasAzul

LoopFimAzul:
    pop r6
    pop r5
    pop r4
    pop r3
    pop r2
    pop r1
    pop r0
    rts

ImprimeStringUnica: 
    push r0
    push r1
    push r2
    push r3
    push r4
    loadn r4, #0
LoopStrUnica:
    loadi r3, r1
    cmp r3, r4
    jeq FimStrUnica
    add r3, r3, r2
    outchar r3, r0
    inc r0
    inc r1
    jmp LoopStrUnica
FimStrUnica:
    pop r4
    pop r3
    pop r2
    pop r1
    pop r0
    rts

ImprimeStrPos:
    call ImprimeStringUnica
    rts

ImprimeInt:
    push r0
    push r1
    push r2
    push r3
    
    loadn r2, #10
    div r3, r1, r2 
    mod r1, r1, r2 
    
    loadn r2, #48 
    add r3, r3, r2
    add r1, r1, r2
    
    outchar r3, r0
    inc r0
    outchar r1, r0
    
    pop r3
    pop r2
    pop r1
    pop r0
    rts

; --- INPUT ---

WaitUserSpace:
    push r0
    push r1
    push r2
    loadn r0, #32  ; Space
    loadn r1, #255 ; Empty
LoopWaitSpace:
    inchar r2
    cmp r2, r1
    jeq LoopWaitSpace
    cmp r2, r0
    jne LoopWaitSpace
    pop r2
    pop r1
    pop r0
    rts

InputReiniciarOuSair:
    push r0
    push r1
    push r2
    
    loadn r1, #255
    
LoopWaitYN:
    inchar r0
    cmp r0, r1
    jeq LoopWaitYN 
    
    loadn r2, #'y'
    cmp r0, r2
    jeq FimWaitYN
    loadn r2, #'Y'
    cmp r0, r2
    jeq FimWaitYN
    
    loadn r2, #'n'
    cmp r0, r2
    jeq ExecutarSaida
    loadn r2, #'N'
    cmp r0, r2
    jeq ExecutarSaida
    
    jmp LoopWaitYN

ExecutarSaida:
    call LimpaTela
    halt

FimWaitYN:
    pop r2
    pop r1
    pop r0
    rts

LerEntradaNumerica:

; REGISTRADORES:
;   r0: (Output) Acumulador do valor final (Resultado).
;   r1: (Temp) Caractere lido / Dígito atual.
;   r2: (Temp) Usado para tratamento ASCII e eco na tela.
;   r3: (Const) Tecla ENTER (13).
;   r4: (Const) Multiplicador base decimal (10).
;   r5: (Input) Posição onde os números digitados aparecerão.
    push r1
    push r2
    push r3
    push r4
    ; push r5
    
    loadn r0, #0  ; Zera resultado
    loadn r4, #10 ; Base 10
    loadn r3, #13 ; Código Enter
    ; loadn r5, #800

LoopLerNumero:
    inchar r1       ; Lê teclado
    loadn r2, #255  ; Verifica se buffer vazio
    cmp r1, r2
    jeq LoopLerNumero
    
    cmp r1, r3       ; Verifica se é ENTER
    jeq FimLerNumero ; se (r1==r3)
    
    loadn r2, #0 
    add r2, r1, r2 
    outchar r2, r5  ; Imprime o digito na posição r5
    inc r5             ; Avança cursor visual      
     
    loadn r2, #48   ; Conversão ASCII -> Inteiro ; '0' em ASCII
    sub r1, r1, r2  ; '5' (53) - '0' (48) = 5
    
    ; Matemática: Resultado = (Resultado * 10) + NovoDigito
    mul r0, r0, r4 
    add r0, r0, r1
    jmp LoopLerNumero

FimLerNumero:
    ; pop r5
    pop r4
    pop r3
    pop r2
    pop r1
    rts

LerInputChar:
    loadn r1, #255
EsperarTecla:
    inchar r0
    cmp r0, r1
    jeq EsperarTecla
    rts

LimpaTela: ;toda a tela é setada como espaco (limpa)
    push r0
    push r1
    push r2
    loadn r0, #1200
    loadn r1, #0
    loadn r2, #' '
LoopLimpaTela: ; faz isso na extensao inteira da tela, quando chega em 1200 para
    outchar r2, r1
    inc r1
    cmp r1, r0
    jne LoopLimpaTela
    pop r2
    pop r1
    pop r0
    rts

Delay:
    push r0
    loadn r0, #3000
DelayLoop:
    dec r0
    jnz DelayLoop
    pop r0
    rts