*------------------------------------------------------------
* Program    : GR-DZ4-ZAD2
* Written by : Alexander Gustovarac
* Date       : 08.01.2026.
* Description: 2. zadatak, 4. domeæe zadaæe iz graðe raèunala
*------------------------------------------------------------
DATA 	EQU $2000	
PROG 	EQU $1000

	ORG DATA
	
        ORG $6000
BROJ:	DS.L 2

        ORG $6020
REZULTAT:   DS.W 1
TEMP:       DS.W 1	

	ORG PROG
START:
        CLR.W   REZULTAT	; REZULTAT = 0

        MOVE.L  BROJ, D0	; Prebaci gornje 32-bitni dio broja u D0
	
        MOVEQ   #8, D1		; 8 hex znamenki za brojac

LOOP_HI:
        MOVE.L  D0, -(A7)       ; Poziv fjn ZNAMENKA(D0, &TEMP)
        MOVE.L  #TEMP, -(A7)    
        JSR     ZNAMENKA

	MOVE.W	TEMP, D2	; REZULTAT += TEMP
	ADD.W	REZULTAT, D2
	MOVE.W	D2, REZULTAT

        LSR.L   #4, D0		; Ukloni zadnju znamenku
        
        SUBQ.W  #1, D1		; Ako je ostalo ponovi postupak
        BNE     LOOP_HI


        MOVE.L  BROJ+4, D0	; Prebaci donje 32-bitni dio broja u D0
        
        MOVEQ   #8, D1		; 8 hex znamenki za brojac

LOOP_LO:
        MOVE.L  D0, -(A7)	; Poziv fjn ZNAMENKA(D0, &TEMP)
        MOVE.L  #TEMP, -(A7)
        JSR     ZNAMENKA

        MOVE.W	TEMP, D2	; REZULTET += REZULTAT
	ADD.W	REZULTAT, D2
	MOVE.W	D2, REZULTAT
	
        LSR.L   #4, D0		; Ukloni zadnju znamenku
        SUBQ.W  #1, D1
        BNE     LOOP_LO

END:
	MOVE.B 	#9,D0		; Halt simpulator
	TRAP 	#15
	
ZNAMENKA:
        MOVEM.L D0/A0, -(A7)	; Sacuvaj registre D0 i A0

        MOVE.L  16(A7), D0	; Ucitaj 32-bitni broj
        
        ANDI.L  #$F, D0		; Ostavi samo zadnja hex znamenku

        MOVEA.L 12(A7), A0	; Ucitaj adresu za spremiti rezultat
        
        MOVE.W  D0, (A0)	; Spremi znamenku u *A0

        MOVEM.L (A7)+, D0/A0	; Vrati registre D0 i A0
        
        MOVE.L	(A7), 8(A7)	; Pomaknuti stari PC 8 mjesta unazad
        
        ADDQ.L  #8, A7		; Ukloni parametre sa stoga
        
        RTS
	
	END START		; end of source




*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~8~
