# Casesplanner

Gedeeld bord om de maandelijkse cases van het team te verdelen naar FTE en beschikbaarheid, met een aparte stapel voor cases die door afwezigheid blijven liggen.

Eén bestand (`index.html`), gehost op GitHub Pages, met de gegevens in Supabase. Het bord is afgeschermd met één teamwachtwoord; de browser onthoudt het na de eerste keer.

## Eenmalig instellen

### 1. Supabase
1. Maak een project op [supabase.com](https://supabase.com) (regio: Europa, bijv. Frankfurt).
2. **SQL Editor → New query**: plak de inhoud van `supabase-setup.sql` en klik **Run**.
3. **Authentication → Sign In / Providers → Email**: laat Email aan en zet **Allow new users to sign up** uit.
4. **Authentication → Users → Add user → Create new user**: maak het teamaccount aan, bijv. `team@casesplanner.nl`, met het teamwachtwoord, en vink **Auto Confirm User** aan. Het mailadres hoeft niet te bestaan.
5. **Project Settings → API**: kopieer de **Project URL** en de **anon public** sleutel.

### 2. Bord koppelen
Open `index.html`, zoek `CP_CONFIG` bovenin en vul de twee waarden in:

```js
window.CP_CONFIG={
  supabaseUrl:'https://abcdefgh.supabase.co',
  supabaseAnonKey:'eyJhbGciOi...',
  teamEmail:'team@casesplanner.nl'
};
```

De anon-sleutel mag in een openbare repo staan: zonder het teamwachtwoord geeft hij geen toegang tot de gegevens (dat regelt de row level security uit het SQL-script). Zet nooit de **service_role**-sleutel in dit bestand.

### 3. GitHub Pages
**Settings → Pages → Build and deployment**: Source *Deploy from a branch*, branch `main`, map `/ (root)`. Na een minuut staat het bord op `https://<gebruiker>.github.io/<repo>/`.

## Gebruik
- Openen: vul het teamwachtwoord in (eenmalig per browser). Wachtwoord wijzigen kan in Supabase bij Authentication → Users.
- Kies bovenaan **Wie ben jij?**; afgevinkte cases komen op jouw naam.
- **Apart zetten** (standaard): cases die afwezigen niet kunnen doen gaan naar de rode stapel. Vink bij een case **Uit de stapel** aan als je er een uit pakt.
- **Verdeel over de rest**: verdeelt de stapel over wie volledig beschikbaar is (of iedereen die beschikbaar is, via *Extra naar*).

## Zonder Supabase
Laat je `CP_CONFIG` leeg, dan bewaart het bord alles alleen in je eigen browser (handig om te testen).
