*-----------------------------------------------------------
*	Prvi zadatak (DZ4, ak. god. 2025./2026.)
*-----------------------------------------------------------
PROG	EQU	$5000
DATA	EQU	$6000

	ORG	DATA
POCETAK	DS.L	1
DULJINA	DS.B	1

        ORG     PROG
START:	
	LEA	POCETAK, A0	; A0 = adresa na kojoj je adresa iduceg lista
	MOVEQ	#0, D0		; D0 = brojac neparnih elemenata
	MOVEQ	#0, D1		; ocistimo D1 jer DBRA gleda D1.W (tj. 2 bajta)
	MOVE.B	DULJINA, D1	; D1 = broj elemenata vezane liste
	
	BEQ	GOTOVO		; ako je lista prazna
	
	SUBQ	#1, D1		; zbog DBRA

PETLJA:
	MOVEA.L	(A0), A0	; pomak na sljedeci
	MOVE.B	4(A0), D2	; D2.B = iduci BCD broj
	LSR.B	#1, D2
	BCC.S	DALJE		; skoci ako broj nije neparan

	ADDQ	#1, D0		; inace povecaj brojac neparnih
	
DALJE:	
	DBRA	D1, PETLJA
	
GOTOVO:
	; ubacujemo broj neparnih kao iduci element liste (na adresi $6020)
	MOVE.L	#$6020, (A0)
	MOVE.B	D0, $6024 
	
	; povecamo duljinu liste za 1
	ADDI.B	#1, DULJINA
	
	MOVE.B	#9,D0
	TRAP	#15

	END	START

