*-----------------------------------------------------------
*	Prvi zadatak (DZ3, ak. god. 2025./2026.)
*-----------------------------------------------------------
PROG	EQU	$4000
DATA	EQU	$5010

	ORG	DATA
BROJ	DS.W	1
REZ	DS.B	1

        ORG     PROG
START:	
	MOVEQ	#0, D0		; brojac pocetno na 0
	MOVE.W	BROJ, D1
	MOVEQ	#15, D2		; za izvrsavanje petlje 16 puta
	
PETLJA:
	LSR.W	#1, D1
	BCS.S	DALJE		; ako ispao 1 onda skoci na DALJE

	ADD.B	#1, D0		; inace povecaj brojac	

DALJE:	
	DBRA	D2, PETLJA
	
	MOVE.B	D0, REZ		; spremanje brojac kao rezultata

	MOVE.B	#9,D0
	TRAP	#15

	END	START

; Ideja koristena u prikazanom rjesenju:
;	Za svih 16 bitova ulaza ponovimo sljedece:
;	Napravimo logicki shift za mjesto udesno - ako je trenutno
;	posljednja binarna znamenka bila 1, ona shiftom nestaje
;	i postavlja se zastavica C = 1. U tom slucaju preskacemo
;	povecavanje brojaca bitova koji su 0. Inace, ako
;	trenutno zadnji bit nije bio 1, ne skace se nego se poveca
;	vrijednost brojaca.