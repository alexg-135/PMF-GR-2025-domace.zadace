*-----------------------------------------------------------
*	Drugi zadatak (DZ2, ak. god. 2025./2026.)
*-----------------------------------------------------------
DATA		EQU 	$3016
PROG 		EQU 	$4000   ; promijenjeno $3000 u $4000

		ORG 	DATA
BROJ        	DS.W 	1       ; promijenjeno .B u .W
REZULTAT    	DS.B    1

		ORG 	PROG
POCETAK: 	MOVE.B  BROJ, D0
            	AND.B   #$0F, D0
            	MOVE.B  D0, REZULTAT
            
            	MOVE.B  BROJ, D0
            	AND.B   #$F0, D0
            	LSR.B   #4, D0  ; promijenjeno #1 u #4
            	ADD.B   D0, REZULTAT

		MOVE.B 	#9,D0
		TRAP 	#15

		END 	POCETAK


; gore je prikazano rjesenje 2(b) podzadatka

; ---------- OBJASNJENJE ZA 2(a) PODZADATAK ----------
; Nakon pokretanja asemblera za program iz zadatka,
; vidimo da se on prevodi u binarni kod koji je u memoriji
; spremljen na adresama od $3000 do $301F. To znaci
; da bi korisnik unosom vrijednosti varijable BROJ na
; adresi $3016 prije pokretanja programa ,,pregazio"
; dio binarnog koda prikazanog programa te se program  
; kne bi korektno izvrsio. Prema tome je potrebno program
; spremiti na adrese koje ne ukljucuju adrese varijabli
; koje su zadane u zadatku, npr. od adrese $4000.
;
; Zatim, varijabla REZULTAT treba se nalaziti na adresi
; $3018, a ne $3017 kako se dobiva programom iz zadatka.
; To mozemo popraviti tako da pri rezervaciji mjesta u
; memoriji, preskocimo i adresu $3017 tako da REZULTAT
; pocinje od adrese $3018.
;
; Konacno, kako bi dobili vodecu heksadekadsku znamenku
; 8-bitne varijable BROJ potrebno je donji bajt podatkovnog
; registra D0 (u kojem smo spremili tu 8-bitnu vrijednost)
; shiftati (tj. posmaknuti) za ukupno 4 bita, a ne za 1 bit
; kako je bilo navedeno u programu iz zadatka.