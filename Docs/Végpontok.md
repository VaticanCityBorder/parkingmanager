# Az összes REST API végpont

## Parkolók és parkolóhelyek

| Végpont | Leírás |
| ------- | ------ |
| `GET /parkolok?q=&addr=` | Parkolók listázása, keresés, szabad helyek |
| `GET /parkolok/{id}` | Parkoló részletei, szabad helyek, statisztika |
| `GET /parkolok/{id}/berlet-tipusok` | Elérhető bérletek és árak |

## Felhasználók és hitelesítés

| Végpont | Leírás |
| ------- | ------ |
| `POST /auth/regisztracio` | Felhasználói fiók létrehozása |
| `POST /auth/belepes` | Felhasználói belépés |
| `GET /felhasznalok/me` | Saját adatok lekérdezése |
| `DELETE /felhasznalok/me` | Fióktörlés (a bérletek is törlődnek) |

## Bérletek és fizetések

| Végpont | Leírás |
| ------- | ------ |
| `GET /felhasznalok/me/berletek` | Saját bérletek lekérdezése |
| `POST /berletek` | Bérletvásárlás (`tipus_id`, rendszám, ország, márka, típus). `FUGGOBEN` bérletet hoz létre, és visszaadja a Stripe fizetési linket |
| `POST /stripe/webhook` | Fizetés után a bérlet `AKTIV` lesz |

## Adminisztráció

| Végpont | Leírás |
| ------- | ------ |
| `POST /admin/auth/belepes` | Admin JWT |
| `GET /admin/parkolok` | A saját parkolók listázása (főadmin: mind) |
| `GET /admin/parkolok/{id}/parkolasok?aktiv=true` | Jelenleg parkoló autók listázása |
| `DELETE /admin/parkolasok/{id}` | Parkolás törlése, naplózva |
| `GET /admin/parkolok/{id}/berletek` | Bérletes felhasználók listázása |
| `GET, PATCH, DELETE /admin/berletek/{id}` | Bérlet megtekintése, módosítása (lejárat, márka, típus), törlése, naplózva |
| `GET /admin/parkolok/{id}/kapuk` | Kapuk és sorompóállapot lekérdezése |
| `PATCH /admin/kapuk/{id}/mod` | Sorompó kézi nyitása, zárása vagy automata módba állítása, naplózva |
| `GET /admin/naplo?admin_id=&parkolo_id=&tol=&ig=` | Napló lekérdezése (csak olvasható) |
| `GET, POST /admin/adminok` | Adminok listázása, új admin létrehozása |
| `PUT /admin/adminok/{id}/parkolok` | Adminhoz rendelt parkolók beállítása |
| `DELETE /admin/adminok/{id}` | Admin anonimizálása (email → `deleted-ID`, név és jelszó NULL, parkolók leválasztva) |

## Egyéb eszközök

| Végpont | Leírás |
| ------- | ------ |
| `GET /kioszk/{token}` | Szabad helyek lekérdezése (30 másodpercenként) |
| `POST /eszkozok/szkenner-esemenyek` | Rendszám érkezése, válasz: `NYIT`, `NEM_NYIT` vagy `FIZETES_SZUKSEGES` + összeg |
| `POST /eszkozok/fizetesek` | A POS jelzi a sikeres vagy sikertelen fizetést |
| `POST, PATCH /admin/szervezetek`, `/admin/parkolok`, `/admin/parkolok/{id}/kapuk`, `/kioszkok`, `/berlet-tipusok` | Törzsadatok kezelése |
