*------------------------------------------------------------
* Program    : GR-DZ3-ZAD2
* Written by : Alexander Gustovarac
* Date       : 04.12.2025.
* Description: 2. zadatak, 3. domeæe zadaæe iz graðe raèunala
*------------------------------------------------------------
DATA 	EQU $5000	
PROG 	EQU $3000

	ORG DATA
START:	DS.L 1
DULJINA:	DS.W 1
STX:	EQU $02
ETX:	EQU $03
	
	ORG PROG
POCETAK:
	MOVE.W 	#0, DULJINA	;DULJINA = 0
	MOVE.W	#0, D1		;D1 = DULJINA = 0
	MOVEA.L	START, A0	;Ucitaj START u A0
	
TRAZI:				;Trazimo STX
	MOVE.B 	(A0)+, D0	;D0 = trenutni znak
	CMP.B	#STX, D0	;D0 ?= STX
	BNE	TRAZI		;Ako je razlicito trazi dalje

BROI:				;Trazimo ETX
	MOVE.B 	(A0)+, D0	;D0 = trenutni znak
	CMP.B 	#ETX, D0	;D0 ?= ETX
	BEQ 	KRAJ		;Ako je naden ETX zaustavi program
	ADD.W	#1, D1		;Ako nije ETX, povecaj brojac
	JMP	BROI		;Pocni trazenje ispocetka
	
KRAJ:	
	MOVE.W	D1, DULJINA	;DULJINA = D1 //= BROJAC	
	MOVE.B 	#9,D0
	TRAP 	#15
	
	END POCETAK



*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~8~
