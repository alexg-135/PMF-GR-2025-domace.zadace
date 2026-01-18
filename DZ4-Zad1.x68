*------------------------------------------------------------
* Program    : GR-DZ4-ZAD1
* Written by : Alexander Gustovarac
* Date       : 08.01.2026.
* Description: 1. zadatak, 4. domaæa zadaæe iz graðe raèunala
*------------------------------------------------------------
DATA:		EQU	$2000
PROG:		EQU	$1000

	ORG	DATA
	
LISTA:		DC.L	$6000
LISTA_NEW: 	DC.L	$6020

	ORG	PROG
START:				; poèetak programa
	
	MOVEA.L	(LISTA), A0	; postavi pokazivaè na listu

	MOVE.B	4(A0), D0	; postavi brojac
	MOVE.B 	#0, D1		; postavi D1 = 0

LOOP:				; loop dok D0 nije 0
	CMP.B	#0, D0		; provjeri ako je D0 == 0 te ako je završi petlju
	BEQ	LOOP_END
	
	MOVEA.L	(A0), A0	; postavi pokazivaè na sljedeci
	
	MOVE.B 	4(A0), D2	; D2 = element interacije
	
	LSR.B	#1, D2		; izbaci iz broja desni bit
	
	BCC	LOOP_NEXT	; skoèi na LOOP_NEXT ako je zastavica C == 0 tj desni bit je 0 (broj je paran)

	ADDQ.B	#1, D1		; poveèaj brojaè za 1 ako je C == 1 tj broj je neparan	
	
LOOP_NEXT:
	ADDI.B	#-1, D0		; smanji koliko je preostalo za 1
	
	JMP	LOOP		; kreni na sljedeci
	
LOOP_END:
	MOVE.L	(LISTA_NEW), (A0) ; postavi pokazivaè u listi na novi node liste
	
	MOVEA.L	(A0), A0	; postavi pokazivaè na sljedeci
	
	MOVE.B	D1, 4(A0)	; spremi podatak u listu

	MOVEA.L	(LISTA), A0	; postavi pokazivaè na poèetak listu
			
	ADDQ.B	#1, 4(A0)	; povecaj koliko lista ima elementata
	
	MOVE.B	#9,D0		; halt simulator
	TRAP	#15
			
	END	START		; last line of source






*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~8~
