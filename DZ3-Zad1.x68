*------------------------------------------------------------
* Program    : GR-DZ3-ZAD1
* Written by : Alexander Gustovarac
* Date       : 04.12.2025.
* Description: 1. zadatak, 3. domaæa zadaæe iz graðe raèunala
*------------------------------------------------------------
DATA:	EQU	$5010
PROG:	EQU	$2100

	ORG	DATA
BROJ:	DS.W	1		; variabla BROJ velièine 16b (2B)
REZ:	DS.B	1		; variabla BROJ velièine 8b (1B)
	
	ORG	PROG
START:				; poèetak programa
	MOVE.B	#0, REZ		; postavljanje REZ = 0
	MOVE.W	BROJ, D1	; D1 = BROJ
	MOVE.L	#15, D0		; Ponavljanje 16. puta
	
LOOP:				; petlja koja se ponavlja 16. puta
	MOVE.W 	D1, D2		; perbaci BROJ u D2
	AND.W	#1, D2		; Ostavi zadnji bit
	CMP.W 	#1, D2		; Usporedi je li je zadnji bit 1
	BEQ 	PRES		; ako je ne poveæaj REZ
			
	ADD.B 	#1, REZ		
PRES:	
	LSR	#1, D1		; pomakni na sljedeæi bit
	DBRA 	D0, LOOP	; ponovi 16 puta
	
	MOVE.B	#9,D0		; halt simulator
	TRAP	#15			
	END	START		; last line of source





*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~8~
