*------------------------------------------------------------
* Program    : GR-DZ2-ZAD2
* Written by : Alexander Gustovarac
* Date       : 30.09.2025.
* Description: 2. zadatak, 2. domeæe zadaæe iz graðe raèunala
*------------------------------------------------------------
DATA 	EQU $3016	
PROG 	EQU $3020	; $3000 => $3020

	ORG DATA
BROJ 	DS.B 2		; DS.B 1 => DS.B 2
REZULTAT	DS.B 1

	ORG PROG
POCETAK:	MOVE.B BROJ, D0
	AND.B #$0F, D0
	MOVE.B D0, REZULTAT
	
	MOVE.B BROJ, D0
	AND.B #$F0, D0
	LSR.B #4, D0	; LSR.B #1, D0 => LSR.B #4, D0
	ADD.B D0, REZULTAT
	
	MOVE.B #9,D0
	TRAP #15
	
	END POCETAK

;------------------------------------------------------------
; RJEŠENJE: (Ispravak koda)
;
; 	Prvi problem je u tome što PROG ($3000 - $3020) dio 
; prelazi preko DATA dijela ($3016-$3018). Iz toga razloga 
; kod radi s memorijom samog programa a ne s drugom memorijom
; => DATA dio ostavljen na $3016, dok je PROG prebaèen na 
; $3020
;
; 	Drugi problem je što se REZULTAT ne nalazi na adresi
; $3018 nego na $3017 jer BROJ zauzima samo 1B pa je sljedeæa
; adresa pada na REZULTAT, $3017.
; => Kako je dopušteno samo mijenjanje postojeæih linija koda
; postavit æemo da varijabla BROJ zauzima 2B umjesto 1B kako bi
; REZULTAT bio na ispravnoj adresi.
;
;	Treæi problem je u tome što kod pomicanje bitova iz
; danog primjera #D0 dobijemo $69 umjesto $0D jer je zapravo
; potrebno pomaknuti broj za 4 bita tj jednu znamenku udesno
; gledajuæi u bazi 16. Jer jedna znamenka zauzima 4 bita
; memorije
; => LSR umjesto da pomièe 1b æemo promijeniti da pomièe
; 4b kako bi to bila 1 znamenka u hex. sustavu
;------------------------------------------------------------
*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~8~
