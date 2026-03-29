               IDENTIFICATION DIVISION.
       PROGRAM-ID. FINANCA-DELUXE.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  DATA-SISTEMA.
           05 ANO-SYS  PIC 9(04).
           05 MES-SYS  PIC 9(02).
           05 DIA-SYS  PIC 9(02).
       
       01  VAR-CALC.
           05 N1       PIC 9(08)V99 VALUE ZERO.
           05 N2       PIC 9(08)V99 VALUE ZERO.
           05 RES-ED   PIC Z.ZZZ.ZZ9,99.
           05 OP       PIC X.

       01  CONTAS.
           05 SALARIO  PIC 9(08)V99 VALUE ZERO.
           05 GASTOS   PIC 9(08)V99 VALUE ZERO.
           05 SOBRA    PIC Z.ZZZ.ZZ9,99.

       01  MENU-OPC    PIC 9.
       01  PAUSA       PIC X.

       SCREEN SECTION.
       01 TELA-MENU.
           05 BLANK SCREEN.
           * --- MOLDURA SUPERIOR ---
           05 LINE 02 COL 10 VALUE "**************************************************".
           05 LINE 03 COL 10 VALUE "* SISTEMA FINANCEIRO - 2026            *".
           05 LINE 04 COL 10 VALUE "**************************************************".
           
           * --- CALENDARIO LATERAL ---
           05 LINE 06 COL 45 VALUE "[ CALENDARIO ]".
           05 LINE 07 COL 45 VALUE "--------------".
           05 LINE 08 COL 45 VALUE "DATA: ".
           05 LINE 08 COL 51 PIC 99 FROM DIA-SYS.
           05 LINE 08 COL 53 VALUE "/".
           05 LINE 08 COL 54 PIC 99 FROM MES-SYS.
           05 LINE 08 COL 56 VALUE "/".
           05 LINE 08 COL 57 PIC 9999 FROM ANO-SYS.
           
           * --- OPCOES ---
           05 LINE 07 COL 12 VALUE "1. [ ] CALCULAR CONTAS".
           05 LINE 09 COL 12 VALUE "2. [ ] CALCULADORA".
           05 LINE 11 COL 12 VALUE "3. [ ] EXIBIR DATA FULL".
           05 LINE 13 COL 12 VALUE "4. [X] SAIR DO SISTEMA".
           
           * --- RODAPE ---
           05 LINE 16 COL 10 VALUE "--------------------------------------------------".
           05 LINE 17 COL 10 VALUE "ESCOLHA UMA OPCAO (1-4): ".
           05 COL PLUS 1 PIC 9 TO MENU-OPC.
           05 LINE 18 COL 10 VALUE "--------------------------------------------------".

       PROCEDURE DIVISION.
       INICIO.
           ACCEPT DATA-SISTEMA FROM DATE YYYYMMDD.
           PERFORM UNTIL MENU-OPC = 4
               DISPLAY TELA-MENU
               ACCEPT TELA-MENU
               
               EVALUATE MENU-OPC
                   WHEN 1 PERFORM ROTINA-FINANCAS
                   WHEN 2 PERFORM ROTINA-CALC
                   WHEN 3 PERFORM ROTINA-DATA-FULL
               END-EVALUATE
           END-PERFORM.
           STOP RUN.

       ROTINA-FINANCAS.
           DISPLAY BLANK SCREEN.
           DISPLAY "========================================".
           DISPLAY "       CALCULO DE CONTAS DO MES         ".
           DISPLAY "========================================".
           DISPLAY " ".
           DISPLAY " > DIGITE SEU SALARIO: R$ " WITH NO ADVANCING. 
           ACCEPT SALARIO.
           DISPLAY " > TOTAL DE GASTOS:    R$ " WITH NO ADVANCING.
           ACCEPT GASTOS.
           COMPUTE N1 = SALARIO - GASTOS.
           MOVE N1 TO SOBRA.
           DISPLAY " ".
           DISPLAY "----------------------------------------".
           DISPLAY " SALDO DISPONIVEL: R$ " SOBRA.
           DISPLAY "----------------------------------------".
           DISPLAY " ".
           DISPLAY "APERTE [ENTER] PARA VOLTAR AO MENU...". 
           ACCEPT PAUSA.

       ROTINA-CALC.
           DISPLAY BLANK SCREEN.
           DISPLAY "========================================".
           DISPLAY "           CALCULADORA COBOL            ".
           DISPLAY "========================================".
           DISPLAY " ".
           DISPLAY "PRIMEIRO NUMERO: " WITH NO ADVANCING.
           ACCEPT N1.
           DISPLAY "OPERACAO (+ - * /): " WITH NO ADVANCING.
           ACCEPT OP.
           DISPLAY "SEGUNDO NUMERO: " WITH NO ADVANCING.
           ACCEPT N2.
           EVALUATE OP
               WHEN "+" ADD N1 TO N2 GIVING N1
               WHEN "-" SUBTRACT N2 FROM N1
               WHEN "*" MULTIPLY N1 BY N2 GIVING N1
               WHEN "/" DIVIDE N1 BY N2 GIVING N1
           END-EVALUATE.
           MOVE N1 TO RES-ED.
           DISPLAY " ".
           DISPLAY " >>> RESULTADO: " RES-ED.
           DISPLAY " ".
           DISPLAY "APERTE [ENTER] PARA VOLTAR...". 
           ACCEPT PAUSA.

       ROTINA-DATA-FULL.
           DISPLAY BLANK SCREEN.
           DISPLAY "****************************************".
           DISPLAY "* DATA DO SISTEMA            *".
           DISPLAY "****************************************".
           DISPLAY " ".
           DISPLAY "        HOJE E: " DIA-SYS "/" MES-SYS "/" ANO-SYS.
           DISPLAY " ".
           DISPLAY "****************************************".
           DISPLAY "APERTE [ENTER] PARA VOLTAR...".
           ACCEPT PAUSA.