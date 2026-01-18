*-----------------------------------------------------------
*	Drugi zadatak (DZ3, ak. god. 2025./2026.)
*-----------------------------------------------------------
PROG	EQU	$4000
DATA	EQU	$5000

STX	EQU	$02
ETX	EQU	$03

	ORG	DATA
START	DS.L	1
DULJINA	DS.W	1

        ORG     PROG
POCETAK:	
	MOVEQ	#0, D0
	MOVEA.L	START, A0
	
	MOVE.B	#STX, D1
	MOVE.B	#ETX, D2
	
TRAZI_STX:
	CMP.B	(A0)+, D1
	BNE	TRAZI_STX
	
TRAZI_ETX:
	CMP.B	(A0)+, D2
	BEQ.S	GOTOVO
	ADDQ	#1, D0
	BRA	TRAZI_ETX
	
GOTOVO:
	MOVE.W	D0, DULJINA
	
	MOVE.B	#9,D0
	TRAP	#15

	END	POCETAK

; Ideja koristena u prikazanom rjesenju:
; Prvo trazimo vrijednost $02, a zatim brojimo sve do $03.