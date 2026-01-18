*-----------------------------------------------------------
*	Prvi zadatak (DZ2, ak. god. 2025./2026.)
*-----------------------------------------------------------
        ORG     $2000
VAR     DS.L    1

        ORG	$1000
START:	
	MOVE.L	#VAR, A0
	    
	MOVE.B	3(A0), D0
	MOVE.B	(A0), 3(A0)
	MOVE.B	D0, (A0)
	    
	MOVE.B	2(A0), D0
	MOVE.B	1(A0), 2(A0)
	MOVE.B	D0, 1(A0)

	MOVE.B	#9,D0
	TRAP	#15

	END	START

; Napomena: 
;	Pri adresiranju smo u izvršivim instrukcijama (ovdje: MOVE)
;	koristili trenutno adresiranje (#VAR), podatkovni registar D0,
;	adresni registar A0 te indirektno adresiranje pomocu adresnog
;	registra ((A0)) i indirektno adresiranje pomocu adresnog registra
;	uz odmak (3(A0), 2(A0), 1(A0)).
;
; Ideja koristena u prikazanom rjesenju:
;	Promatramo cetiri bajta varijable VAR (tj. cetiri bajta od adrese
;	VAR): prvi bajt, drugi bajt, treci bajt, cetvrti bajt.
;	Prvo smo (pomocu podatkovnog registra D0) zamijenili vrijednosti 
;	prvog i cetvrtog bajta varijable VAR (cija adresa se nalazi u 
;	adresnom registru A0). Zatim smo (ponovo pomocu podatkovnog 
;	registra D0) zamijenili vrijednosti drugog i treceg bajta 
;	varijable VAR.