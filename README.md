
Lihtne PHP + MySQL autorendi veebirakendus, mis töötab Linuxi Apache serveris.

## Funktsioonid
- autode kuvamine andmebaasist
- auto detailvaade
- broneerimine kuupäevadega
- admin login
- autode lisamine ja haldamine
- kasutajate ja broneeringute süsteem

## Tehnoloogiad
- PHP
- MySQL
- Apache (Linux server)
- Bootstrap 5

## Failistruktuur
- public/ – avalikud lehed
- admin/ – admini vaated
- inc/ – ühendus ja ühised failid
- sql/ – SQL failid
- README.md – dokumentatsioon

##Paigalduse kokkuvõte-lühidalt tegin nii
Paigaldasin projekti Linuxi serverisse, kasutades Apache veebiserverit.
1. Kopeerisin projekti kausta /var/www/html
2. Lõin MySQL andmebaasi nimega `autorent`
3. Importisin SQL faili, mis lõi tabelid cars, users ja reservations
4. Lisasin testandmed tabelitesse
5. Seadistasin andmebaasi ühenduse failis inc/db.php
6. Kontrollisin, et veebileht töötab brauseris

## Andmebaas
Tabelid:
- cars
- users
- reservations

## Tõestus
Projektist on tehtud pildid:
- töötav veebileht
- andmebaasi tabelid
- tabel koos andmetega

## Pildid

### Avaleht
![Avaleht](screenshots/avaleht.png)

### Andmebaasi tabelid
![Tabelid](screenshots/tabelid.png)

### Broneeringud
![Broneeringud](screenshots/bron.png)

### Admin vaade
![Admin](screenshots/admin.png)
