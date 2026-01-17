# 1. Preduvjeti

Za pokretanje projekta potrebno je imati instalirano:

- PostgreSQL (verzija 13 ili novija)
- pgAdmin 4
- Visual Studio (2022 ili noviji)
- instaliran workload “.NET desktop development”
- .NET Framework
- Npgsql (NuGet paket – automatski se povlači pri otvaranju projekta)

Sve je bilo izrađeno i pokrenuto na Windows operacijskom sustavu.

# 2. Postavljanje baze podataka
## 2.1 Kreiranje baze
1. Pokrenuti pgAdmin 4
2. Spojiti se na PostgreSQL server
3. Kreirati novu bazu podataka (npr.):
- biljke_db

## 2.2 Kreiranje tablica i testnih podataka
1. Otvoriti Query Tool u pgAdminu
2. Otvoriti datoteku:
- kreiranje.sql
3. Izvršiti cijelu skriptu

Skripta će:
- kreirati sve potrebne tablice
- definirati ENUM tipove
- kreirati okidače i funkcije
- ubaciti početne testne podatke

## 2.3 Brisanje baze
Za potpuno uklanjanje svih podataka i tablica:
1. Otvoriti brisanje.sql
2. Izvršiti skriptu u pgAdminu

# 3. Postavljanje aplikacije u Visual Studio-u

1. Otvoriti .sln datoteku iz predanog projekta
2. U datoteci Database.cs provjeriti konekcijski string:
- private static readonly string connString = "Host=localhost;Port=5432;Username=postgres;Password=postgres;Database=biljke_db";
3. Po potrebi prilagoditi:
- korisničko ime
- lozinku
- naziv baze

Sada kada imate bazu koja vam je pokrenuta (npr. pgAdmin4), kada ste promjenili konekcijski string na vašu bazu u Database.cs klasi, možete pokrenuti aplikaciju.

# 4. Funkcionalnosti aplikacije
Aplikacija omogućuje:
- pregled biljaka i njihovih osnovnih podataka
- dodavanje novih biljaka
- izmjenu postojećih podataka
- dodavanje događaja (zalijevanje, gnojenje, presadivanje)
- pregled povijesti promjena (temporalna baza)
- automatsko bilježenje događaja (aktivna baza)
- dodavanje jedne slike i jedne bilješke po biljci
- brisanje biljke uz kaskadno uklanjanje povezanih podataka

# 5. Napomena o slikama
- Aplikacija sprema putanju do slike, a ne samu sliku u bazu.
- Slike moraju postojati na lokalnom računalu
- Ako slika ne postoji na navedenoj putanji, neće se prikazati
