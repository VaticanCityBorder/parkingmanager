# Adatbázis ER diagramja

```mermaid
erDiagram
  SZERVEZET ||--o{ PARKOLO : birtokol
  SZERVEZET |o--o{ ADMIN : alkalmaz
  PARKOLO ||--o{ ELLENORZOPONT : tartalmaz
  PARKOLO ||--o{ KIOSZK : "kijelzi"
  PARKOLO ||--o{ BERLET_TIPUS : kinal
  PARKOLO ||--o{ PARKOLAS : fogad
  PARKOLO ||--o{ ADMIN_PARKOLO : "kezelheto"
  ADMIN ||--o{ ADMIN_PARKOLO : kezel
  ADMIN ||--o{ ADMIN_NAPLOZAS : vegez
  AUTO ||--o{ PARKOLAS : parkol
  AUTO ||--o{ BERLET : "vonatkozik"
  FELHASZNALO ||--o{ BERLET : vasarol
  BERLET_TIPUS ||--o{ BERLET : "tipusa"

  SZERVEZET {
    int Szervezet_ID PK
    string Nev
  }
  PARKOLO {
    int Parkolo_ID PK
    int Szervezet_ID FK
    string Cim
    int Osszes_hely
    int Perc_dij
    int Kihajtasi_turelem
    int Kijarat_szint
  }
  ELLENORZOPONT {
    int Ellenorzopont_ID PK
    int Parkolo_ID FK
    int Honnan_szint
    int Hova_szint
    string Sorompo_mod
  }
  KIOSZK {
    int Kioszk_ID PK
    int Parkolo_ID FK
    string Token UK
  }
  AUTO {
    int Auto_ID PK
    string Rendszam
    string Orszag
    string Marka
    string Tipus
  }
  PARKOLAS {
    int Parkolas_ID PK
    int Auto_ID FK
    int Parkolo_ID FK
    datetime Behajtas
    datetime Kihajtas
    int Max_tavolsag
    int Dij
    boolean Fizetve
  }
  FELHASZNALO {
    int Felhasznalo_ID PK
    string Email UK
    string Teljes_nev
    string Jelszo_hash
    datetime Letrehozva
    datetime Utolso_bejelentkezes
  }
  BERLET_TIPUS {
    int Tipus_ID PK
    int Parkolo_ID FK
    string Nev
    int Napok
    int Ar
  }
  BERLET {
    int Berlet_ID PK
    int Felhasznalo_ID FK
    int Auto_ID FK
    int Tipus_ID FK
    datetime Kezdet
    datetime Lejarat
    int Ar
    string Statusz
    string Stripe_ID
  }
  ADMIN {
    int Admin_ID PK
    int Szervezet_ID FK
    string Email UK
    string Nev
    string Jelszo_hash
    boolean Fo_admin
  }
  ADMIN_PARKOLO {
    int Admin_ID PK, FK
    int Parkolo_ID PK, FK
  }
  ADMIN_NAPLOZAS {
    int Naplozas_ID PK
    int Admin_ID FK
    datetime Idopont
    string Reszletek
  }
```

# Osztálydiagram 1/2

*(Két részre lett bontva az olvashatóság érdekében)*

```mermaid
classDiagram
  direction LR

  class Szervezet {
    +int id
    +String nev
  }
  class Parkolo {
    +int id
    +String cim
    +int osszesHely
    +int percDij
    +int kihajtasiTurelem
    +int kijaratSzint
  }
  class Ellenorzopont {
    +int id
    +int honnanSzint
    +int hovaSzint
    +SorompoMod sorompoMod
    +bejarat() boolean
    +kijarat() boolean
  }
  class Kioszk {
    +int id
    +String token
  }
  class Auto {
    +int id
    +String rendszam
    +String orszag
    +String marka
    +String tipus
  }
  class Parkolas {
    +int id
    +DateTime behajtas
    +DateTime kihajtas
    +int maxTavolsag
    +int dij
    +boolean fizetve
    +aktiv() boolean
    +frissitMaxTavolsag(int tavolsag) void
  }
  class Felhasznalo {
    +int id
    +String email
    +String teljesNev
    +String jelszoHash
    +DateTime letrehozva
    +DateTime utolsoBejelentkezes
  }
  class BerletTipus {
    +int id
    +String nev
    +int napok
    +int ar
  }
  class Berlet {
    +int id
    +DateTime kezdet
    +DateTime lejarat
    +int ar
    +String statusz
    +String stripeId
  }
  class Admin {
    +int id
    +String email
    +String nev
    +String jelszoHash
    +boolean foAdmin
  }
  class AdminNaplozas {
    +int id
    +DateTime idopont
    +String reszletek
  }

  Szervezet "1" --> "0..*" Parkolo : birtokol
  Szervezet "0..1" --> "0..*" Admin : alkalmaz
  Parkolo "1" --> "0..*" Ellenorzopont : tartalmaz
  Parkolo "1" --> "0..*" Kioszk : kijelzi
  Parkolo "1" --> "0..*" BerletTipus : kinal
  Parkolo "1" --> "0..*" Parkolas : fogad
  Admin "0..*" -- "0..*" Parkolo : kezel
  Admin "1" --> "0..*" AdminNaplozas : vegez
  Auto "1" --> "0..*" Parkolas : parkol
  Auto "1" --> "0..*" Berlet
  Felhasznalo "1" --> "0..*" Berlet : vasarol
  BerletTipus "1" --> "0..*" Berlet : tipusa
```

# Osztálydiagram 2/2

```mermaid
classDiagram
  direction TB

  class PublikusController
  class EszkozController
  class AdminController

  class AuthService {
    +regisztral(adat) void
    +felhasznaloBelepes(email, jelszo) String
    +adminBelepes(email, jelszo) String
  }
  class ParkoloService {
    +keres(q) List
    +reszletek(id) Parkolo
    +kioszkSzabadHelyek(token) int
  }
  class ParkolasService {
    +esemenyFeldolgoz(Ellenorzopont, RendszamEsemeny) KapuValasz
    +fizetesRogzit(parkolasId, sikeres) void
    +szabadHelyek(parkoloId) int
  }
  class BerletService {
    +vasarol(felhasznaloId, tipusId, autoAdat) String
    +aktival(stripeId) void
  }
  class AdminService {
    +parkolasTorol(Admin, parkolasId) void
    +berletModosit(Admin, berletId, valtozas) void
    +berletTorol(Admin, berletId) void
    +sorompoModBeallit(Admin, ellenorzopontId, mod) void
    +naploListaz(szuro) List
    +adminLetrehoz(adat) Admin
    +adminAnonimizal(adminId) void
  }
  class StripeService {
    +fizetesiLinkLetrehoz(Berlet) String
    +webhookEllenoriz(body, alairas) String
  }
  class Adatmegorzes {
    +torolRegiParkolasok() void
    +torolArvaAutokat() void
    +torolInaktivFelhasznalokat() void
  }

  class DijszamitoService {
    +szamol(Parkolas, Parkolo, mikor) int
  }
  class BerletEllenorzo {
    +ervenyes(Berlet, Auto, parkoloId, mikor) boolean
  }
  class JogosultsagService {
    +hozzaferhet(Admin, parkoloId) boolean
  }

  class RendszamEsemeny {
    +String rendszam
    +String orszag
    +DateTime idopont
  }
  class KapuValasz {
    +Dontes dontes
    +int osszeg
  }

  PublikusController --> AuthService
  PublikusController --> ParkoloService
  PublikusController --> BerletService
  EszkozController --> ParkolasService
  AdminController --> AdminService

  ParkoloService --> ParkolasService
  ParkolasService --> DijszamitoService
  ParkolasService --> BerletEllenorzo
  BerletService --> StripeService
  AdminService --> JogosultsagService

  ParkolasService ..> RendszamEsemeny
  ParkolasService ..> KapuValasz
```

# Komponensdiagram

```mermaid
flowchart LR
  subgraph KL["Frontend"]
    PUB["Weboldal<br/>keresés, térkép, bérletvásárlás"]
    ADM["Admin oldal"]
    KIO["Kioszk nézet"]
  end

  subgraph HW["Hardver (scope-on kívül)"]
    CAM["Rendszámolvasó kamerák"]
    POS["POS terminál"]
    SOR["Sorompók"]
  end

  subgraph BE["Backend"]
    direction TB
    API["API"]
    BL["Üzleti logika"]
    JOB["Ütemezett adattörlés"]
  end

  DB[("Adatbázis")]
  STRIPE["Stripe"]
  MAPS["Helymeghatározás<br>(Google Maps)"]

  PUB -->|"REST / JSON, HTTPS"| API
  ADM -->|"JSON, HTTPS + JWT"| API
  KIO -->|"GET /kioszk/token"| API
  CAM -->|"JSON"| API
  POS -->|"fizetés eredménye"| API
  API -->|"NYIT / NEM_NYIT / FIZETES"| SOR
  API --> BL
  BL --> DB
  JOB --> DB
  BL -->|"fizetési link"| STRIPE
  STRIPE -->|"webhook"| API
  PUB -.-> MAPS
```
