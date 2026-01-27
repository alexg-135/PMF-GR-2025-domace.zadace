*-----------------------------------------------------------
*	Drugi zadatak (DZ4, ak. god. 2025./2026.)
*-----------------------------------------------------------
PROG		EQU	$5000
DATA		EQU	$6000

		ORG	DATA
BROJ		DS.L	2
		DS.L	6	; tako da REZULTAT bude $6020
REZULTAT	DS.W	1

        	ORG     PROG
POCETAK:	
		LEA	BROJ, A0
		MOVE.L	(A0)+, D0	; (D0.L,D1.L) = 64 bitni ulaz
		MOVE.L	(A0), D1
		MOVEQ	#0, D2	; D2 = rezultat
		
PETLJA:
		; stavimo parametre na stog
		MOVE.L	D0, -(A7)
		MOVE.L	#$6008, -(A7)	; zadnja znamenka ide na $6008
		
		JSR	ZNAMENKA
		
		ADD.W	$6008, D2	; dodaj dobivenu znamenku (s $6008)
		
		LSR.L	#4, D0 ; ukloni znamenku tako da dobijemo sljedecu
		CMPI.L	#0, D0	; provjera ima li jos znamenaka
		BNE	PETLJA
		
		; ako je u D0 nula, provjeri jesmo li vec obradili i dio iz D1
		CMPI.L	#0, D1
		BEQ.S	GOTOVO
		
		; inace sve ponovi, ali za dio iz D1 (i stavi D1 na 0)
		MOVE.L	D1, D0
		MOVEQ	#0, D1
		BRA	PETLJA
		
GOTOVO:		MOVE.W	D2, REZULTAT
	
		MOVE.B	#9,D0
		TRAP	#15
		
ZNAMENKA:
		; spremanje konteksta na stog
		MOVEM.L	D0/A0, -(A7)
		
		; dohvat podataka sa stoga
		MOVE.L	12(A7), A0
		MOVE.L	12+4(A7), D0
		
		; odredimo rezultat i spremimo ga
		AND.W	#$F, D0
		MOVE.W	D0, (A0)
		
		; obnovimo kontekst i ocistimo stog
		MOVEM.L	(A7)+, D0/A0
		MOVE.L	(A7), 8(A7)
		ADDQ	#8, A7

		RTS

		END	POCETAK
