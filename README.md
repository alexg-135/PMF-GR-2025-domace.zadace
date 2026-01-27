# PMF: Građa računala

## Domaće zadaće (2025)

- Kolegij: [Građa računala](https://web.math.pmf.unizg.hr/nastava/gr/)

## 1. Domaća zadaća

### Zadatak 1 i 2 ([PDF](./GR_DZ1_2526.pdf))

Rjesenje se nalazi [OVDJE](/AG20251009%20-%20Domaća%20Zadaća%20-%20Građa%20Računala.pdf) te službeno rješenje možete pronaći [OVDJE](./GR_DZ1_2526_rj.pdf)

## 2. Domaća zadaća 

### Zadatak 1 ([PDF](./GR_DZ2_2526.pdf))

> Napišite program za MC68k koji mijenja poredak bajtova 32-bitne varijable VAR s adrese ```$2000``` iz big endian u little endian (drugim riječima, potrebno je okrenuti poredak bajtova kao u primjeru ispod). Pritom je od podatkovnih i adresnih registara dozvoljeno koristiti jedino registre ```D0``` i ```A0```. U ovome zadatku je zabranjeno koristiti apsolutno adresiranje u (izvršivim) instrukcijama (kao što je ```MOVE``` instrukcija).

Rješenje možete pronaći [OVDJE](./DZ2-Zad1.x68) te slušbeno rješenje možete pronaći [OVDJE](./rj-zad1-dz1-2526.X68)

### Zadatak 2 ([PDF](./GR_DZ2_2526.pdf))

> Zu dani program koji je priložen uz zadatak:
>
> 1. Detaljno objasnite zašto ovaj program ne radi korektno.
>
> 2. Popravite potrebne linije prikazanog koda tako da program ispravno radi ono što se od njega očekuje. Dozvoljeno je samo popraviti prikazane linije koda - nije dozvoljeno dodavanje dodatnih linija u prikazani kod!

Rješenje možete pronaći [OVDJE](./DZ2-Zad2.x68) te službeno rješenje možete pronaći [OVDJE](./rj-zad2-dz2-2526.X68)

## 3. Domaća zadaća

### Zadatak 1 ([PDF](./GR_DZ3_2526.pdf))

> Napišite program za _MC68000_ koji odreduje broj bitova koji su jednaki ```0``` u 16-bitnoj varijabli ```BROJ``` s adrese ```$5010``` i spremite rezutat u 8-bitnu varijablu ```REZ``` s adrese ```$5012```.

Rješenje možete pronači [OVDJE](./DZ3-Zad1.x68) te službeno rješenje možete pronaći [OVDJE](./rj-zad1-dz3-2526.X68)

### Zadatak 2 ([PDF](./GR_DZ3_2526.pdf))

> Napišite program za _MC68000_ koji odreduje duljinu ASCII poruke. Poćetna adresa niza znakova medu kojima se nalazi poruka sadržana je u 32-bitnoj varijabli ```START``` s adrese ```$5000```. Početni znak poruke je ```$02``` (```STX```), a krajnji ```$03``` (```ETX```). Spremite duljinu poruke (broj znakova izmedu ```STX``` i ```ETX```, ne računajući ta dva znaka!) u 16-bitnu varijablu ```DULJINA``` s adrese ```$5004```. Poznato je (ne treba provjeravati!) da se u nizu znakova medu kojima je poruka nalazi točno jedan znak ```STX``` i točno jedan znak ```ETX``` (pri čemu se znak ```STX``` nalazi u nizu znakova negdje prije znaka ```ETX```).

Rješenje možete pronači [OVDJE](./DZ3-Zad2.x68) te službeno rješenje možete pronaći [OVDJE](./rj-zad2-dz3-2526.X68)

## 4. Domaća zadaća

### Zadatak 1 ([PDF](./GR_DZ4_2526.pdf))

> Napišite program za _MC68000_ koji u vezanoj listi 8-bitnih (nenegativnih) BCD brojeva odreduje koliko ima neparnih brojeva. Taj broj treba zatim dodati na kraj te vezane liste. Početna adresa vezane liste dana je na adresi ```$6000``` dok je duljina vezane liste (tj. broj elemenata u vezanoj listi) dan 8-bitnom vrijednosti s adrese ```$6004```. List u vezanoj listi sastoji se od 32-bitne adrese idu´ceg lista i 8-bitnog BCD broja. Neka novi list bude spremljen od adrese ```$6020```. Pritom program ne smije koristiti neku od sljedećih instrukcija: ```AND```, ```ANDI```, ```DIVS```, ```DIVU```, ```SUB```, ```SUBA```, ```SUBI```, ```SUBQ```, ```SUBX```.

Rješenja možete pronaći [OVDJE](./DZ4-Zad1.x68) te službena rješenja možete pronaći [OVDJE](./rj-zad1-dz4-2526.X68)

### Zadatak 2 ([PDF](./GR_DZ4_2526.pdf))

> Potrebno je napisati program za _MC68000_ koji će zbrojiti vrijednosti heksadecimalnih znamenki 64-bitnog nenegativnog broja i spremiti dobiveni 16-bitni rezultat na sljedeći način:
>
> 1. Prvo napišite funkciju ```ZNAMENKA``` koja preko stoga prima 32-bitni nenegativni broj (ne 64-bitni - vidi _2. dio zadatka_) te 32-bitnu adresu na koju treba spremiti 16-bitni
rezultat. Rezultat koji funkcija sprema je vrijednost posljednje znamenke dobivenog 32-bitnog broja. Vrijednosti svih registara trebaju nakon poziva funkcije imati istu vrijednost kao što su imali prije poziva funkcije, a parametre koje je funkcija dobila treba ukloniti sa stoga.
>
> 2. Zatim napišite glavni program koji će upotrebom funkcije iz _podzadatka 1_ zbrojiti vrijednosti heksadekadskih znamenki 64-bitnog nenegativnog broja ```BROJ``` s adrese ```$6000``` te spremiti dobiveni zbroj u 16-bitnu varijablu ```REZULTAT``` s adrese ```$6020```. Pri upotrebi funkcije iz _podzadatka 1_ ona se poziva na svakom od dva 32-bitna dijela danog broja (pritom znamenke koje su dodane u sumu treba odgovarajućim
shiftovima ukloniti iz odgovarajućeg dijela broja).

Rješenje možete naći [OVDJE](./DZ4-Zad2.x68) te službeno rješenje možete naći [OVDJE](./rj-zad1-dz4-2526.X68)

<!--## Riješenost:

 | Zadaća             | Točnost | Bodovi | Bodovi |
|--------------------|---------|--------|--------| 
| 01. Domaća zadaća  | 100%    | 5/5    | 5      |
| 02. Domaća zadaća  | 100%    | 5/5    | 5      |
| 03. Domaća zadaća  | 100%    | 5/5    | 5      |
| 04. Domaća zadaća  | 100%    | 5/5    | 5      |
|                    |         |        | 20     | -->