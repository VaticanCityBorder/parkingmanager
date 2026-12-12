# Működés

A program egy parkoló/parkológarázs/parkolóház (továbbiakban csak parkoló) menedzselő rendszer. Nyilvántartja a jelenleg parkoló autókat, parkolási előzményeket, és a bérletes felhasználókat. Egyszerre több parkolót is lehet vele egy rendszerben kezelni, és minden adminisztrátort le lehet korlátozni egyes parkolókra. A felhasználók tudnak bérletet venni, amivel további fizetés nélkül tudnak a bérlet ideje alatt akármennyit parkolni. A nem bérletes felhasználók parkolási ára percre pontosan van kiszámolva, és a távozáskor közvetlenül a sorompónál kell a kiszámolt árat bankkártyával POS terminálon kifizetni. Az alkalmazás három fő webes elérési ponttal rendelkezik:

## 1. Felhasználói felület:

A főoldal amit bárki látogathat akár bejelentkezés nélkül is. Egy ezen belüli menüpontban érhető el a bérletvásárlás funkció. Az itt megadott adatok bekerülnek az adatbázisba, és az adott rendszámú autó a bérlet lejáratáig további fizetés nélkül parkolhat (a sorompó automatikusan kinyílik távozáskor). Egy másik menüponton belül érhető el az összes működésben lévő parkoló földrajzi helye és megnevezése (pl.: Budapest, Kelenföld - 6 szintes parkolóház), szabad helyeinek száma, és egyéb látogatási statisztikája. Az oldalon lehet ezek között keresni is, hogy a felhasználó gyorsabban megtalálja az adott parkolót. Helyadatok használatával megjeleníthető a felhasználóhoz legközelebbi parkoló is, és egy gombbal megnyitható a térképen a navigáció használatához.

## 2. Adminisztrációs oldal:

Az adminisztrátorok beléphetnek, megnézhetnek, valamint módosíthatnak olyan adatokat amikhez egy átlagos felhasználó nem férhet hozzá, de csak a specifikusan rájuk kiosztott parkolóhoz/parkolókhoz. Vannak főadminisztrátorok is, akik hozzáférnek az összes parkoló adataihoz, amiket ugyanúgy tudnak kezelni. Az adminisztrátorok jogosultságai közé tartoznak:

- A jelenleg parkoló autók megtekintése és törlése
- A bérletes felhasználók adatainak megtekintése és módosítása, valamint bérlet törlése
- A sorompók manuális nyitása/zárása, automatikus működésének felülírása

Ha egy adminisztrátor adatokat módosít, vagy ír felül, akkor az adatbázisba bekerül a változtatásról egy naplózás ami tartalmazza a módosítás adatait, hogy minden beavatkozás visszakereshető legyen. Az adatbázis ezen részét csak a főadminisztrátorok látják, törölni pedig még ők sem tudnak belőle.

## 3. Kioszk nézet:

Az oldal privát tokenekkel ellátott URL-ekkel rendelkezik a kioszk nézethez. Ez az az oldal ami kitehető a parkolók bejáratában lévő monitorokra, és ez mutatja a szabad helyek számát. Ezen az oldalon nincsenek interaktálható elemek, az egyetlen célja, hogy tájékoztatást nyújtson azoknak is akik nem nézik meg a weboldalt a saját eszközeiken.

# Projekt scope

Fontos leszögezni, hogy a megfelelő hardware beszerzése a projekt hatáskörén kívül van. Hogy a rendszer használható legyen, az adott parkolónak az alábbiaknak kell megfelelnie:

- Kiépített parkológarázs, vagy parkolóház egy, vagy több emelettel.
- Legalább egy-egy konkrét, nem kikerülhető bejárat, és kijárat rendszám szkennerrel, sorompóval.
- Több emelet esetén minden két emelet közötti átjárónál egy-egy rendszám szkenner mindkét irányba, hogy számon lehessen tartani mely emeletek között mozgott egy adott autó és melyik irányba.
- Opcionális: Kijelzők a bejárat(ok)hoz a kioszk nézet felhasználásához.

A rendszámok olvasásához szükséges OCR feldolgozást a hardveres kamerák végzik, a backend már egy előfeldolgozott JSON struktúrát fogad.

# Célközönség

A szoftvert olyan cégek hasznosíthatják, akiknek birtokában van egy parkoló amely megfelel a fentebb leírt követelményeknek. A cégek a főadminisztrátorokat megkérve regisztráltathatnak maguknak a rendszerbe adminisztrátorokat, akik majd a saját parkológarázsukat kezelhetik. A felhasználói oldal bárki számára elérhető, akár regisztráció nélkül is.

# Skálázhatóság

A szoftver központi felhőalapú, tehát egyetlen szervert használ minden parkolóhoz. Emiatt lehetséges az, hogy adminisztrátorként távolról kezelhető, valamint így megvalósítható a főadminisztrátori rang. Az adminisztrátorok között a főadminisztrátorok szét tudják bontani, hogy ki melyik parkoló(ka)t kezelheti, így több csoport is állhat a parkolók kezelése mögött, mindegyik a saját adminisztrátoraival.

# Teljesítmény és rendelkezésre állás

A kioszk nézet 30 másodpercenként automatikusan frissíti a megjelenített adatokat, míg a weboldalon, a felhasználók számára látható valós idejű adatok percenként frissülnek. A felhasználói weboldal főoldala kevesebb mint fél másodperc alatt betölt. A bejárati sorompók a szabad helyek számának ellenőrzése után nyílnak, egy másodpercen belül.

# Technikai specifikáció

A frontend webes alapú felület, aminek megjelenítésére a sztenderd HTML, CSS, és JavaScript mellett React van használva.A backend TypeScript alapú és express használatával fogadja a kéréseket. A frontend és backend közti kommunikáció JSON formátumban történik Rest API használatával. Az alkalmazás HTTPS protokollon keresztül Json Web Token alapú hitelesítéssel teszi biztonságossá a kommunikációt. Az online fizetéseket a Stripe kezeli.

# Tesztelés

A rendszer kritikus üzleti logikái (díjszámítás, bérlet érvényesség, jogosultságok) tesztekkel kerülnek lefedésre. Az alkalmazás addig nem nyilvánítható használatra késznek, amíg ezen kritikus tesztek közül bármelyik is sikertelen.

# Adatvédelem és GDPR

A rendszámok és a korábbi parkolási adatok tárolása személyes adatnak minősül. A korábbi parkolási előzmények az adatvédelmi elveknek megfelelően 6 hónap után, a (nem adminisztrátor) felhasználók fiókjai pedig 5 év inaktivitás után automatikusan törlésre kerülnek, valamint minden felhasználónak jogában áll a saját fiókját bármikor törölni a weboldalon keresztül. Az adminisztrátori beavatkozások naplózásai sosem törlődnek, egy adminisztrátor fiókjának törlésekor pedig a hozzá tartozó személyes adatok anonimizálódnak, és olyan formában továbbra is örökre megmaradnak.

# Csapatbeosztás

Az alkalmazás frontendjét Bagaméry Zaránd, a backendet Maurer Viktor készíti. A dokumentáció, és egyéb, projekttel kapcsolatos módosítások közös megegyezés alapján történnek.