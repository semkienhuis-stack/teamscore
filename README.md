# Teamscore: stappenplan (ongeveer 15 minuten, gratis)

De app bestaat uit twee delen:
- **Supabase** bewaart de gegevens: spelers, wedstrijden en cijfers.
- **GitHub Pages** zet de app online op een link die je met het team deelt.

Iedereen kan alles bekijken zonder account. Alleen de trainer logt in om dingen in te vullen.

---

## Deel 1: Supabase (de database)

1. Ga naar **supabase.com**, klik op *Start your project* en maak een gratis account aan (dat kan met je GitHub-account).
2. Klik op **New project**.
   - Name: `teamscore`
   - Database password: kies er een en bewaar hem goed. De app gebruikt hem niet, maar je hebt hem nodig voor beheer.
   - Region: **Central EU (Frankfurt)** of een andere Europese regio.
   - Klik op *Create new project* en wacht een minuut.
3. Klik links op **SQL Editor**. Open `schema.sql`, kopieer de hele inhoud, plak die in de editor en klik op **Run**. Je ziet dan "Success".
4. Zet de trainer op de lijst. Maak de editor leeg, plak deze regel (met het e-mailadres van de trainer) en klik op **Run**:
   ```sql
   insert into trainers (email) values ('trainer@voorbeeld.nl');
   ```
   Wil je zelf ook kunnen invullen? Voer de regel dan nog een keer uit met jouw eigen e-mailadres.
5. Maak het account voor de trainer aan:
   **Authentication** → **Users** → **Add user** → **Create new user**
   - Vul het e-mailadres van de trainer in.
   - Laat de trainer zelf het wachtwoord intypen, of geef het hem daarna persoonlijk door.
   - Vink **Auto Confirm User** aan.
6. Zorg dat niemand anders een account kan maken:
   **Authentication** → **Sign In / Providers** (of *Settings*) → zet **Allow new users to sign up** **uit** → Save.
   (Ook zonder deze stap kan alleen iemand op de trainerslijst iets veranderen, maar zo is het extra veilig.)
7. Haal je twee sleutels op:
   **Project Settings** (tandwieltje) → **Data API** of **API Keys**
   - **Project URL**, bijvoorbeeld `https://abcdefgh.supabase.co`
   - De **publishable key** (begint met `sb_publishable_`) of de **anon public key** (een lange code die begint met `eyJ`)

   ⚠️ Gebruik **nooit** de *secret* of *service_role* key.

8. Open `config.js` in een teksteditor (Kladblok of TextEdit is genoeg), vervang de twee waarden en sla het bestand op.

---

## Deel 2: GitHub Pages (online zetten)

1. Ga naar **github.com** en maak een gratis account aan als je er nog geen hebt.
2. Klik rechtsboven op **+** → **New repository**.
   - Repository name: `teamscore`
   - Kies **Public** (voor gratis GitHub Pages moet de repository openbaar zijn; de gegevens staan in Supabase, niet in GitHub).
   - Klik op *Create repository*.
3. Klik op de link **uploading an existing file**. Sleep **alle bestanden** uit deze map erin (`index.html`, `config.js`, `manifest.webmanifest`, de drie `.png`-bestanden, enzovoort) en klik op **Commit changes**.
4. Ga naar **Settings** → **Pages**.
   - Source: **Deploy from a branch**
   - Branch: **main**, map **/ (root)** → **Save**
5. Wacht 1 à 2 minuten en ververs de pagina. Bovenaan verschijnt je link, bijvoorbeeld:
   `https://jouwnaam.github.io/teamscore/`

---

## Deel 3: Gebruiken

**Trainer:**
1. Open de link en tik rechtsboven op **Trainer** → log in.
2. Ga naar **Beheer**: vul de teamnaam in, voeg spelers toe en plak het programma van voetbal.nl
   (één regel per wedstrijd: `17-01-2027; VV Blauw-Wit; thuis`).
3. Tik na een wedstrijd op die wedstrijd en vul de uitslag in. Vul per speler minuten, goals, assists, kaarten en een cijfer in, en kies de man van de wedstrijd. Tik op **Opslaan**.
4. Met de knop **Invullen** schakel je tussen invullen en bekijken.

**Team:**
- Open de link in **Safari** (iPhone) → deel-knop → **Zet op beginscherm**.
- Android: open de link in **Chrome** → menu (⋮) → **App installeren** of **Toevoegen aan startscherm**.
- Je hebt dan een Teamscore-icoontje en de app opent op het volledige scherm.

---

## Iets aanpassen?
- Een bestand wijzigen kan direct op GitHub: open het bestand, klik op het potloodje en daarna op *Commit changes*. Na een minuut staat de wijziging online.
- Gratis Supabase-projecten worden gepauzeerd als er een week niemand de app opent. Je zet zo'n project met één klik in het Supabase-dashboard weer aan (*Restore project*). Tijdens het seizoen gebeurt dat niet, omdat de app dan gebruikt wordt.
