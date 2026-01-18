*------------------------------------------------------------
* Program    : GR-DZ2-ZAD1
* Written by : Alexander Gustovarac
* Date       : 30.09.2025.
* Description: 1. zadatak, 2. domaæa zadaæe iz graðe raèunala
*------------------------------------------------------------
DATA:	EQU	$2000
PROG:	EQU	$2100

	ORG	DATA
VAR:	DS.L	1		; variabla VAR velièine 32b (4B)
	
	ORG	PROG
START:				; poèetak programa
	MOVEA	#VAR, A0
	
	MOVE.B	0(A0), D0	; zamjena 1. i 4. bita
	MOVE.B	3(A0), 0(A0)
	MOVE.B	D0, 3(A0)
	
	MOVE.B 1(A0), D0	; zamjena 2. i 3 bita
	MOVE.B 2(A0), 1(A0)
	MOVE.B D0, 2(A0)
	
	MOVE.B	#9,D0		; halt simulator
	TRAP	#15			
	END	START		; last line of source


*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~8~
