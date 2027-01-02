# KAYATO Stereo

[English](README.md) · **Deutsch**

Eine Stereoanlage für den Mac: Plattenspieler, Equalizer, Tuner, CD-Player, Kassettendeck, Übungsplayer, Netzwerkplayer
und Verstärker, gezeichnet wie echte Geräte und verkabelt wie echte Geräte. Eine native macOS-App. Version 1.1.2.

**Ein Leckerbissen für alle Vinylnostalgiker: Leg nicht irgendein Exemplar auf, sondern [deine eigene Pressung](#leg-deine-pressung-auf), mit ihrer
Hülle, ihren Mittelbildern und ihren Seiten. Und [auch in ihrer Farbe](#farbiges-vinyl-und-picture-discs).**

**Neu in 1.1.0:** [Nimm den Plattenspieler in die Hand](#nimm-den-plattenspieler-in-die-hand), im Vollbild und in 3D ·
[blättere durch deine ganze Sammlung](#blättere-durch-deine-ganze-sammlung) · [eigene Dateien als ganze Alben](#deine-eigenen-dateien) ·
[im Gleichschritt mit Home Assistant](#im-gleichschritt-mit-home-assistant)

![Der PL-333 schräg von oben auf dem ganzen Bildschirm, mit offener Haube und einer roten Splatter-Platte, dahinter goldene Lichter](docs/images/3d-black-and-gold.webp)

<a href="https://blood-lang.org"><img src="docs/images/blood-icon.svg" alt="Blood" width="56" align="left" hspace="12"></a>

**Erstellt mit [Blood](https://blood-lang.org).** Geräte, Plattenspieler, Klangerzeugung und MP3-Encoder sind in der
Programmiersprache Blood geschrieben; nur eine dünne Schicht zu macOS ist Objective-C und Metal. [So ist es gebaut](#architektur)

<br clear="left">

https://github.com/user-attachments/assets/054c372e-cf23-47ab-b56d-1386c6c46225

![Die Anlage auf dem Schreibtisch eines Macs, auf dem Plattenspieler eine rote Splatter-Platte, an der Wand lehnen Cover; Alben und Cover sind erfunden](docs/images/stack.webp)

## Nimm den Plattenspieler in die Hand

Ein Klick auf **3D**, und der PL-333 schwebt auf dem ganzen Bildschirm. Dreh ihn, kipp ihn, schau ihm unter die Haube oder
auf die Rückseite. Die Platte spielt dabei weiter, und das Licht wandert über die Rillen.

- **Von Hand oder als Show.** Zieh ihn in jede Richtung, oder lass ihn links herum, rechts herum oder zufällig um alle
  Achsen laufen, mit 1 bis 20 Umdrehungen in der Minute. Lässt du ihn los, schwingt er sanft aus.
- **Haube auf, Haube zu.** Auf Knopfdruck, auch mitten in der Drehung.
- **Dein Hintergrund.** Schwarz, einer der vier Räume der Sammlung, das Cover der aufgelegten Platte oder ein eigenes Bild.
  Cover und eigenes Bild auf Wunsch unscharf.
- **Acryl, das spiegelt.** Was hinter dem Plattenspieler steht, siehst du auch in seiner Haube, in jeder Lage anders.
- **Nur der Plattenspieler.** Die Tasten kommen mit einem Klick und gehen nach fünf Sekunden von selbst.

<p>
  <img src="docs/images/3d-own-picture.webp" alt="Der Plattenspieler nach links gekippt, hinter der klaren Haube ein eigenes Bild mit einem Gitarristen" width="66%">
  <img src="docs/images/3d-mountains.webp" alt="Der Plattenspieler schwebt vor verschneiten Bergen" width="31.8%">
</p>

<sub>Diese drei Bilder sind auf dem iPad mit <a href="https://github.com/Nachklang-io/kayato-homeassistant">KAYATO für Home Assistant</a> aufgenommen; es zeigt dasselbe 3D-Modell. Die nächsten stammen vom Mac.</sub>

![Auf dem Mac: von der Seite vor den goldenen Lichtern und gedreht im Plattenladen](docs/images/3d-mac.webp)

Du öffnest ihn mit **3D** in der Leiste oder mit einem Klick auf den Teller und **Vollbild in 3D…**.

| Hand | Was geschieht |
|---|---|
| Klick neben die Tasten | Tasten zeigen oder wegschicken |
| Ziehen, zwei Finger, Pfeiltasten | drehen |
| Zwei Finger drehen / aufziehen | um die Blickachse drehen / vergrößern |
| `1` bis `4` | von Hand, links herum, rechts herum, zufällig |
| `+` `-` | schneller, langsamer |
| `L` oder Leertaste | Haube auf und zu |
| `B` | Hintergründe |
| `0`, Doppelklick / `Esc` | gewohnte Ansicht / beenden |

## Farbiges Vinyl und Picture Discs

War deine rot und durchscheinend? Mit Splatter, marmoriert, halb und halb? Dann dreht sie sich genau so auf dem Teller,
in 3D und mit Licht, das über die Rillen läuft.

![Rot mit schwarzem Splatter, blau-weiß marmoriert, orange in klar und eine Picture Disc auf dem PL-333; Album und Mittelbild sind für dieses Bild erfunden](docs/images/coloured-vinyl.webp)

- **Die Farbe deiner Pressung.** Wähle die Pressung, die du besitzt, und die Platte bekommt die Farbe und das Muster, die
  der Katalog für sie nennt. Durch klares und durchscheinendes Vinyl schimmert der Plattenteller.
- **Sieben Arten.** Einfarbig, marmoriert, Splatter, geteilt, Strahlen, ein Kern in einer anderen Farbe und Picture Discs
  mit ihrem Bild über die ganze Platte.
- **Platte für Platte.** Hat ein Doppelalbum eine rote und eine blaue Platte, legst du eine rote und eine blaue auf.
- **Schnell gefunden.** Farbige Pressungen tragen in der Liste eine kleine Platte in ihrer Farbe, und **Nur farbige** blendet
  den Rest aus.
- **Oder selbst gemischt.** **Farbe der Platte…** im Menü des Plattentellers: 14 Farben, jedes Muster, dauerhaft gemerkt.

Das Muster wird nach den Worten des Katalogs gezeichnet, und jede Pressung bekommt ihr eigenes; es ist kein Foto deines
Exemplars. Die meisten Farben kennt Discogs, dafür brauchst du einen [kostenlosen Schlüssel](#leg-deine-pressung-auf). Ohne
deine Wahl bleibt eine Platte schwarz.

## Leg DEINE Pressung auf

Du spielst nicht einfach das Album. Du legst genau die Platte auf, die **du** hast, oder die, die du vor Jahren verkauft
hast und bis heute vermisst: die britische Erstpressung, die japanische mit Obi, die Nachpressung aus der Grabbelkiste.

![Auswahl der Cover-Version; Album und Cover sind für dieses Bild erfunden](docs/images/versions.webp)

- **Wähle deine Version.** Die App zeigt die Veröffentlichungen eines Albums mit Cover, Jahr, Land, Format und Label. Nimm
  deine: per Rechtsklick auf eine Hülle an der Wand oder im Menü von Plattenteller und CD-Lade.
- **Alles, was dazugehört, kommt mit.** Vorder- und Rückseite der Hülle, Innenhülle und Beiheft, die echten Mittelbilder auf
  der Platte, der echte Aufdruck auf der CD, soweit jemand sie eingescannt hat.
- **Seite A bleibt Seite A.** Die Titel liegen auf den Seiten wie auf der echten Platte. Du drehst sie dort um, wo du sie
  immer umgedreht hast, und ein Doppelalbum legst du Platte für Platte auf.
- **Maxi-Singles.** Eine 12"-Single liegt so groß wie ein Album auf und dreht mit 45, der SPEED-Schalter steht passend.
- **Sie merkt es sich.** Deine Wahl bleibt dauerhaft, auch wenn die Hülle längst nicht mehr an der Wand lehnt. Wählst du
  nichts, nimmt die App die Veröffentlichung, von der am meisten zu sehen ist.
- **Hülle ansehen, während die Platte läuft.** Ein Doppelklick blättert zum nächsten Bild, die rechte Maustaste füllt den
  ganzen Bildschirm.
- **CDs auch.** Die CD senkt sich in Originalgröße und mit ihrem eigenen Aufdruck in die offene Lade, bevor diese schließt.

![Eine CD senkt sich in die Lade des PD-7700](docs/images/cd-drawer.webp)

Die Bilder kommen von [MusicBrainz](https://musicbrainz.org) und dem [Cover Art Archive](https://coverartarchive.org), mit
einem eigenen kostenlosen Schlüssel auch von [Discogs](https://www.discogs.com). Deine Pressung fehlt? Trag sie dort ein,
dann kann sie sich auch auf deinem Plattenteller drehen.

## Blättere durch deine ganze Sammlung

**COVERS** neben dem Arm öffnet ein Fenster mit deinen Hüllen: was du zuletzt gespielt hast, deine Favoriten und mit einem
Discogs-Schlüssel auch **Meine Platten**, also Vinyl und CDs aus deiner eigenen Discogs-Sammlung.

![Die Kiste im Plattenladen: Hüllen zum Durchblättern, darunter Suche und Ordnung](docs/images/collection-crate.webp)

- **Drei Ansichten.** Eine Kiste zum Durchblättern, ein Karussell und ein Album-Fluss, in dem sich die vordere Hülle zu ihrer
  Titelliste umdreht. Ein Doppelklick neben die Hüllen führt zur nächsten.
- **Vier Räume.** Schwarz & Gold, Plattenladen, Nussbaum, Acryl hell. Im Nussbaum-Raum ist die Kiste ein Regal, aus dem dir
  die Hüllenrücken entgegenschauen.
- **Was du siehst, wird aufgelegt.** Doppelklick auf eine Hülle, und ihre Platte kommt auf den Teller. Eine Platte aus deiner Sammlung liegt in genau deiner Pressung auf dem Teller: mit ihrer
  Farbe, ihren Mittelbildern und ihren Seiten. Das Album bei Spotify findet die App über Künstler und Titel. Ist sie nicht
  sicher, fragt sie einmal und merkt es sich. Was es bei Spotify nicht gibt, bleibt zum Ansehen in der Reihe.
- **Schnell gefunden.** Nach Künstler, Titel, Jahr oder Zugang ordnen, suchen oder an den Buchstaben entlangfahren.
- **Bis ins Kleingedruckte.** Im Vollbild wischst du durch alle Bilder einer Pressung. Stammen sie aus dem Cover Art Archive,
  lädt die App den Scan so, wie er hochgeladen wurde: aufziehen, am Rad drehen oder doppelklicken und nachlesen, wer den Bass
  gespielt hat.
- **Dein Mittelbild auf der Platte.** Klick auf den Teller, **Plattenaufdruck wählen…**: Nimm für jede Seite irgendeines der
  Fotos, die die Archive von dieser Pressung haben, oder die Vorder- oder Rückseite der Hülle. Das Bild liegt in
  der Mitte oder auf der ganzen Scheibe, wie bei einer Picture Disc. Die App merkt sich die Wahl.
- **Jeder Scan, den es gibt.** Der Knopf **i** nennt die Größe des Originals in Pixeln und die Quelle. Wurde die Vorder- oder
  Rückseite mehrmals gescannt oder haben Discogs und Spotify sie auch, wischst du hoch und runter durch die Fassungen.

<p>
  <img src="docs/images/collection-ring.webp" alt="Das Karussell im Nussbaum-Raum" width="49%">
  <img src="docs/images/collection-flow.webp" alt="Der Album-Fluss vor hellem Acryl" width="49%">
</p>

<sub>Alben, Künstler und Cover in diesen Bildern sind erfunden.</sub>

| Hand | Im Fenster | Im Vollbild |
|---|---|---|
| `←` `→`, seitlich ziehen oder zwei Finger | blättern | nächstes Bild |
| `↑` `↓`, hoch und runter ziehen oder zwei Finger | blättern | nächste Fassung desselben Bildes |
| `I`, Klick auf **i** | | Größe des Originals in Pixeln, Quelle, Fassung |
| Eingabetaste, Doppelklick auf eine Hülle | auflegen | |
| Leertaste, Klick auf die vordere | umdrehen | |
| `V`, Doppelklick neben die Hüllen | nächste Ansicht | Doppelklick: vergrößern |
| `D` / `F` | nächstes Design / Vollbild | |
| `+` `-` `0`, Aufziehen, Rad | | vergrößern, verkleinern, ganz zeigen |

**Meine Platten** braucht einen [kostenlosen Schlüssel](#leg-deine-pressung-auf) (⚙ → **Hüllen**) und dort den Schalter
**Sammlung zeigen (hinter COVERS)**. Die App liest die Liste nur, alle fünf Stunden neu, und speichert sie nicht.

### Im Gleichschritt mit Home Assistant

Läuft bei dir [KAYATO für Home Assistant](https://github.com/Nachklang-io/kayato-homeassistant) ab 0.16.0, kennen beide
dieselben Platten:

- **Die Alben von dort sind auch hier.** COVERS bekommt eine Liste **Home Assistant** mit den Alben der dortigen Bibliothek.
  Sie spielen über Spotify; was dort keine Nummer hat, sucht die App über Künstler und Titel.
- **Überall dieselben Favoriten**, in derselben Reihenfolge, und die zuletzt gespielten Platten, egal wo du sie aufgelegt hast.
- **Einmal gewählt.** Pressung, Vinylfarbe und Plattenaufdruck gehören zum Album und gehen mit. Farbiges Vinyl hat überall
  dasselbe Muster.
- **Mitspielen.** Mit dem Schalter **Mitspielen, wenn Home Assistant spielt** zeigt der Plattenspieler die Platte, die dort
  läuft, an derselben Stelle und steuert sie. Zu hören ist sie nur über die Lautsprecher dort, und danach liegt wieder deine
  eigene auf.

![Die Alben aus Home Assistant als Karussell im Plattenladen](docs/images/home-assistant-albums.webp)

Die neueste Änderung gilt. Ohne Verbindung geht alles wie bisher, und die Änderungen folgen später. Was auf dem Teller liegt,
ist nur beim Mitspielen gemeinsam; deine Auswahl für den CD-Player bleibt auf dem Mac. Nötig sind Adresse und Zugriffstoken unter ⚙ → **IR-Steuerung**;
**Mit KAYATO dort abgleichen** schaltet es ab.

## Deine eigenen Dateien

Musik, die auf deinem Mac liegt, legst du auf wie jede andere Platte: als ganzes Album, mit Namen und Cover.

- **Dateien oder Ordner wählen.** Klick auf den Plattenteller und wähle **Eigene Audiodateien als Platte…**, an der CD-Lade
  **Eigene Audiodateien als CD…**, am Kassettenfach **Eigene Audiodateien oder gespeicherte Aufnahme…** und am Übungsplayer die Taste **FILE**.
- **Den Rest sagen die Tags.** Titel, Interpret, Album, Jahr, Nummer, Disc und Seite stehen in den Dateien: ID3 in MP3, WAV und AIFF
  und die Tags von M4A und FLAC. Dateien ohne Tags gehen nach ihrem Namen.
- **Mit Cover.** Das Bild aus den Dateien ist auf Hülle und Mittelbild; fehlt es, nimmt die App ein `cover.jpg` oder
  `folder.jpg` daneben.
- **Geschnitten wie eine Platte.** Zwei kurze Songs ergeben eine Single, ein Album füllt zwei Seiten, ein langes bekommt so viele
  Platten, wie es braucht. Steht bei den Nummern `A1` oder `B3`, sind die Seiten genau so geschnitten.
- **Alles andere auch.** Vinylfarbe und Plattenaufdruck sind wählbar, mit Interpret und Album in den Tags auch
  [deine Pressung](#leg-deine-pressung-auf).

Die App spielt MP3, M4A, AAC, FLAC, WAV, AIFF und CAF. Die Dateien bleiben, wo sie sind. Auf einmal passen höchstens 99 Dateien
oder etwa drei Stunden hinein.

## Highlights

- **Ein Plattenspieler in 3D.** Bis zum Armlager modelliert, auf der Grafikkarte beleuchtet, bei jedem Bildwechsel
  bewegt. Haube öffnen, den Arm von Hand führen, und er rastet am Anfang eines Titels ein.
- **Spotify in jedem Abspielgerät.** Playlists werden zu Platten, Alben zu CDs, Songs kommen in den Übungsplayer. Die Nadel
  entscheidet, wo der Song beginnt.
- **Echte Signalwege.** Quelle, Aufnahmewähler, Equalizer-Schleife, Klangregler, Lautsprecher: Was du schaltest, hörst
  du. Auch der Ton anderer Mac-Apps kann durch die Anlage laufen.
- **Ein Kassettendeck, das aufnimmt.** Was der Wahlschalter schickt, wird zur MP3 mit 320 kbit/s, mit einem in Blood
  geschriebenen Encoder.
- **Üben mit A-B-Schleifen.** Tonhöhe und Tempo unabhängig voneinander, für Spotify, eigene Dateien und YouTube.
- **Deine Favoriten.** Alben, Playlists und Lieder für Plattenspieler und CD-Player, in eigener Reihenfolge oder nach dem Alphabet.
- **Platten an der Wand.** Die letzten zehn Cover lehnen maßstabsgerecht neben der Anlage und lassen sich wieder auflegen.
  Ein Schalter unter ⚙ → **Hüllen** räumt sie weg; [COVERS](#blättere-durch-deine-ganze-sammlung) neben dem Arm zeigt viel mehr.
- **Steuert echte Hi-Fi-Geräte.** Infrarot und geschaltete Steckdosen über Home Assistant.
- **Ein natives Programm.** Kein eigener Server, keine Datensammlung. Die Anlage steht ohne Fensterrahmen
  auf dem Schreibtisch, scharf in jeder Größe.

[3D-Modus](#nimm-den-plattenspieler-in-die-hand) · [Farbiges Vinyl](#farbiges-vinyl-und-picture-discs) · [Deine Pressung](#leg-deine-pressung-auf) · [Deine Sammlung](#blättere-durch-deine-ganze-sammlung) · [Home Assistant](#im-gleichschritt-mit-home-assistant) · [Eigene Dateien](#deine-eigenen-dateien) · [Highlights](#highlights) · [Geräte](#geräte) · [Installieren](#installieren) · [Freigaben](#freigaben) · [Architektur](#architektur) ·
[Fehlerbehandlung](#fehlerbehandlung) · [FAQ](#faq) · [Entwickeln](#entwickeln)

## Geräte

| Gerät | Was es kann |
|---|---|
| **PL-333** Plattenspieler | 3D-Modell auf der Grafikkarte. Platten aus Spotify oder aus eigenen Dateien, [ganze Alben](#deine-eigenen-dateien) mit Titeln und Cover; der Arm lässt sich von Hand führen und rastet am Anfang eines Titels ein |
| **GR-777** Equalizer | Zehn Bänder je Kanal, fünf Speicher, doppelte Spektrumanzeige; steuert auf Wunsch ein echtes Gerät per Infrarot |
| **F-550RDS** Tuner | Internetradio aus dem TuneIn-Verzeichnis, 36 Stationsplätze |
| **PD-7700** CD-Player | CDs aus Spotify oder eigenen Dateien, Programm, EDIT für Kassetten, RESERVE; steuert auf Wunsch ein echtes Gerät per Infrarot |
| **CT-737 Mark II** Kassettendeck | Nimmt als MP3 mit 320 kbit/s auf, was der Wahlschalter schickt; Dolby B und C, Musiksuche, drei Bandsorten |
| **PDL-50** Übungsplayer | A-B-Schleife, Tonhöhe, Tempo, vier Speicher je Song; Spotify, eigene Dateien, YouTube im offiziellen Player |
| **N-737** Netzwerkplayer | Spotify mit Zufall, Wiederholung, Warteschlange, Herz und sechs Favoritenlisten; das Cover in groß |
| **Z-5500** Lautsprecher | Die Tasten der Lautsprecher-Fernbedienung per Infrarot |
| **A-676** Verstärker | Eingänge, Klangregler, Lautsprecher A und B, Aufnahmewähler, COMPACT-Ansicht |

![Der offene Plattenspieler](docs/images/pl-333.webp)

![Equalizer und Tuner](docs/images/gr-777-and-f-550rds.webp)

![CD-Player und Kassettendeck](docs/images/cd-and-cassette.webp)

![Übungsplayer und Netzwerkplayer](docs/images/pdl-50-and-n-737.webp)

![Der Verstärker in der COMPACT-Ansicht](docs/images/a-676-compact.webp)

Geräte lassen sich ausblenden und verschieben. Ein **Profil** merkt sich die ganze Ansicht: die Geräte und ihre
Reihenfolge, welche davon an sind, die Größe und den Platz auf dem Bildschirm (Tasten `1` bis `9`; `0` passt die Anlage
in den Bildschirm ein). Die letzten zehn Platten, CDs und Listen lehnen neben der Anlage an der Wand und lassen sich
wieder auflegen. Platte, CD und Kassette liegen nach einem Neustart wieder in ihren Geräten; von selbst startet nichts.

## Installieren

Nötig ist ein Mac mit Apple-Chip und macOS 15 oder neuer.

1. `KAYATO-Blood-1.1.2.dmg` unter [Releases](../../releases) laden, öffnen und **KAYATO Blood** auf **Applications** ziehen.
2. Die App ist signiert und **von Apple beglaubigt** (notarisiert). Beim ersten Start fragt macOS, ob du eine App aus dem
   Internet öffnen möchtest: **Öffnen** wählen.
3. Du kommst von 1.1.1 oder älter? Die waren anders signiert, deshalb fragt macOS noch einmal nach den Freigaben.

Wer einer Datei aus dem Netz nicht trauen möchte, [baut die App selbst](#entwickeln).

**Spotify (optional):** Nötig sind Spotify Premium und eine eigene Client-ID. Unter
[developer.spotify.com](https://developer.spotify.com/dashboard) eine App anlegen, `http://127.0.0.1:8765/` als Redirect
URI eintragen und „Web API“ einschalten. Dann ⚙ → **Spotify** → Client-ID eintragen → **Im Browser anmelden**.

**YouTube-Suche in der App (optional):** ein eigener Schlüssel für die YouTube Data API v3 (⚙ → **YouTube**). Ohne ihn
öffnet sich die Suche im Browser; ein eingefügter Link geht immer.

## Freigaben

macOS fragt, sobald eine Funktion zum ersten Mal eine Freigabe braucht. Alles andere läuft ohne.

| Funktion | Freigabe |
|---|---|
| Mac-Ton über den Verstärker (Spotify mit Equalizer, Effekten und Aufnahme) | Bildschirm- & Systemaudioaufnahme → „Nur Systemaudioaufnahme“ |
| AUX am A-676 (Eingang der Soundkarte) | Mikrofon |
| Infrarot, geschaltete Steckdosen, Alben und Favoriten über Home Assistant | Lokales Netzwerk |

Was die App sich merkt, bleibt auf dem Mac; Favoriten, zuletzt gespielte Platten und die Auswahl je Album gehen auch an dein
eigenes Home Assistant, wenn du mit KAYATO dort abgleichst:

| Was | Wo |
|---|---|
| Einstellungen, Profile, Listen | `~/Library/Application Support/KAYATO Blood/settings.json` |
| Was mit Home Assistant abgeglichen ist und wann | `sync.json` im selben Ordner |
| Spotify-Client-ID und Anmeldung | `spotify.json` im selben Ordner, nur für dich lesbar |
| Zugriffstoken für Home Assistant, YouTube-Schlüssel, Discogs-Schlüssel | im Schlüsselbund von macOS, sonst nirgends |
| Aufnahmen | `~/Music/KAYATO Aufnahmen` |

Die App hat keinen eigenen Server und sammelt nichts. Sie spricht mit Spotify, TuneIn und den Sendern, YouTube und deinem
Home Assistant, und zwar jeweils nur, wenn du sie benutzt. Für echte Hüllen schickt sie Künstler, Titel und Strichcode eines
Albums an MusicBrainz und lädt Bilder aus dem Cover Art Archive; sie liegen in `~/Library/Caches/KAYATO Blood`. Das lässt
sich unter ⚙ → **Hüllen** abschalten. Mit einem Discogs-Schlüssel, den du dort eingibst, gehen Künstler und Titel auch an
Discogs, wenn etwas fehlt; dessen Bilder werden nicht gespeichert. Bei eigenen Dateien fragt
die App die Archive nur, wenn die Dateien kein Bild haben oder du eine Version wählst. Zeigst du deine Sammlung, liest die App
dort auch deren Liste und merkt sich davon nur die Nummern der Veröffentlichungen, die du einem Album zugeordnet hast.

## Architektur

Die App ist ein einziger Prozess. Der Zustand der ganzen Anlage ist ein Wert, `rack.Rack`. Jede Taste, jeder Klick und
jeder Takt der Uhr ist eine Nachricht; `rack.update` ändert den Zustand, `rack.draw` macht daraus das Bild. Was Zeit
braucht, läuft in einem eigenen Thread. Jeder davon hat einen Schreibtisch, einen Wert hinter einem Schloss, auf dem
Aufträge abgelegt und Ergebnisse abgeholt werden. So hält ein langsames Netz weder das Bild noch den Ton auf.

```mermaid
flowchart LR
    user([Klicks, Tasten, Uhr]) --> update[rack.update]
    update --> state[(rack.Rack:<br/>Zustand aller Geräte)]
    state --> draw[rack.draw:<br/>Fronten, Anzeigen, Fenster]
    state <--> studio{{Studio}}
    state <--> desks{{Schreibtische}}
    state --> stage{{Bühne}}
    studio <--> engine[Ton: Engine, EQ, Verstärker]
    studio <--> files[Lader · Radio · Aufnahme]
    desks <--> net[Spotify · Home Assistant · YouTube<br/>MusicBrainz · Cover Art Archive · Discogs]
    desks <--> painter[Maler: Fronten, Etiketten, Hüllen]
    stage --> metal[Plattenspieler: Metal, bei jedem Bildwechsel]
```

**Der Ton** läuft wie durch Kabel. In Blöcken von wenigen Millisekunden erzeugt `engine.Engine` den Ton jedes Geräts,
schickt ihn über den Aufnahmewähler zum Deck und über den Eingangswähler, die Equalizer-Schleife und die Klangregler zu
den Lautsprechern. Die Mechanik eines Geräts (Nadel, Laser, Band) bestimmt, was sein Player spielt. Mit *Mac-Ton über den
Verstärker* holt ein Process Tap von Core Audio den Ton der anderen Apps an die Stelle des Geräts, das Spotify spielt.

**Spotify** wird über seine Web API gesteuert: Ein Gerät sagt, welchen Song es ab welcher Sekunde hören möchte, und ein
Lotse (`spotify/steer.blood`) leitet daraus den nächsten Befehl ab. Den Ton macht die App von Spotify.

**Der Plattenspieler** ist ein Gittermodell, das ein Metal-Shader beleuchtet. Der Zeichen-Thread rechnet eine Kopie der
Mechanik auf den Zeitpunkt jedes Bildwechsels voraus. Deshalb laufen Arm, Teller und Haube auch dann gleichmäßig, wenn
das Fenster gerade beschäftigt ist.

| Ordner | Inhalt |
|---|---|
| `app/src/rack` | die Anlage: Nachrichten, Anordnung, Fenster, Profile, was gemerkt wird |
| `app/src/tt`, `eq`, `tuner`, `cd`, `deck`, `loops`, `netplay`, `pod`, `amp` | je Gerät ein Ordner: Zustand, Tasten, Anzeigen |
| `app/src/engine`, `sound`, `mp3`, `tags` | Ton-Engine; die Threads darum herum; MP3-Encoder in Blood; die Tags eigener Dateien |
| `app/src/front`, `scene`, `wall` | gezeichnete Fronten; 3D-Modell; Hüllen an der Wand |
| `app/src/spotify`, `radio`, `tube`, `home`, `archive`, `vinyl` | Spotify, TuneIn, YouTube-Suche, Home Assistant, echte Hüllen, farbiges Vinyl |
| `app/src/setup`, `words` | die Einstellungsdatei; Englisch und Deutsch |
| `app/host/mac` | die dünne Schicht in Objective-C für alles, was Blood nicht erreicht: Tonausgabe und -eingang, Dekodieren, HTTPS, Schlüsselbund, Fenster, Metal |
| `app/host/linux` | Platzhalter, damit Tests und Bilder unter Linux laufen |
| `tools` | App-Paket und Disk-Image, Schriften-Generator, Prüfungen für Shader, Grafikkarte und die Verbindung zu Home Assistant |
| `.github/workflows` | bauen und testen auf einem Mac bei GitHub, lassen die App von Apple beglaubigen und hängen das Disk-Image an ein veröffentlichtes Release |

## Fehlerbehandlung

Die Regel: Die Anlage spielt weiter, die Meldung sagt, was zu tun ist, und nichts wird endlos wiederholt.

- **Im Code.** Eine Blood-Funktion, die fehlschlagen kann, sagt das in ihrer Signatur (`fails`), und der Aufrufer muss
  damit umgehen. Hilfs-Threads machen aus Fehlern einen kurzen Text auf ihrem Schreibtisch; er erscheint in der Zeile
  über der Anlage oder in dem Fenster, zu dem er gehört.
- **Netz.** Anfragen haben Zeitgrenzen. Nach einem fehlgeschlagenen Befehl an Spotify wartet der nächste zwei Sekunden.
  Nur eine Pause wird sofort noch einmal geschickt, denn ein Song mit abgehobener Nadel darf nicht weiterlaufen.
- **Fehlende Freigabe.** Die Funktion schaltet sich ab und bietet an, die richtige Seite der Systemeinstellungen zu öffnen.
- **Einstellungen.** Eine unlesbare Einstellungsdatei hält die App nicht auf: Sie startet mit Standardwerten. Zahlen
  außerhalb ihres Bereichs werden zurückgeholt.
- **Fehlende Dateien.** Wurde eine eigene Datei verschoben, bleibt ihr Titel auf Platte, CD oder Kassette stehen, ist aber stumm.

| Meldung | Grund und Abhilfe |
|---|---|
| Nicht bei Spotify angemeldet | ⚙ → Spotify → Im Browser anmelden |
| Bitte die Spotify-App auf diesem Mac öffnen und kurz etwas abspielen | Spotify Connect kennt das Gerät noch nicht. Der Meldung folgen, dann noch einmal versuchen |
| Spotify: bitte ab- und wieder anmelden, dafür ist eine weitere Berechtigung nötig | Die Anmeldung ist älter als die Funktion. Unter ⚙ einmal ab- und wieder anmelden |
| Port 8765 ist belegt … | Ein anderes Programm benutzt den Port der Anmeldung. Dieses während der Anmeldung beenden |
| Die Spotify-Anmeldung wurde abgelehnt / hat zu lange gedauert | Client-ID und Redirect URI prüfen, dann neu anmelden |
| TuneIn antwortet nicht / Kein Stream gefunden | Das Verzeichnis oder der Sender ist nicht erreichbar. Einen anderen Sender versuchen |
| Keine dieser Dateien lässt sich abspielen | Der Mac kann das Format nicht lesen, oder die Dateien sind geschützt. In MP3, M4A oder FLAC umwandeln |
| Nur die ersten Dateien sind dabei … | Mehr als 99 Dateien oder etwa drei Stunden gewählt. Den Rest getrennt auflegen |
| Home Assistant nicht erreichbar | Adresse und Netz prüfen, dazu die Freigabe „Lokales Netzwerk“ |
| Zugangsschlüssel abgelehnt (401) | In Home Assistant ein neues langlebiges Zugriffstoken anlegen und unter ⚙ → IR-Steuerung eintragen |
| macOS-Erlaubnis fehlt … | In den Systemeinstellungen erlauben, dann die Funktion wieder einschalten |
| Sound output error … | Das Ausgabegerät hat abgelehnt. In den Systemeinstellungen oder unter ⚙ → A-676 SPEAKERS ein anderes wählen |
| Recording not saved … | Freien Platz und den Zugriff auf `~/Music/KAYATO Aufnahmen` prüfen |

## FAQ

**macOS sagt, die App lasse sich nicht öffnen.** Siehe [Installieren](#installieren), Schritt 2.

**Spotify spielt, aber der Equalizer tut nichts.** Der Ton von Spotify läuft nicht von selbst durch die Anlage. ⚙ →
**Ton** → *Mac-Ton über den Verstärker* einschalten. Dann läuft jede App des Macs hindurch.

**Nach dem Abheben der Nadel spielt Spotify noch einen Moment.** Ohne *Mac-Ton über den Verstärker* muss die Pause erst zu Spotify
unterwegs sein. Mit dieser Funktion ist die Anlage sofort still.

**Spotify spielt, aber ich höre nichts.** Ein Blick auf den A-676: Ist er an, ist der richtige Eingang gewählt, sind die
Lautsprecher A oder B an? Danach prüfen, ob die Spotify-App selbst stumm ist.

**LIKE und RECENT am N-737 tun nichts.** Sie brauchen Rechte, die eine ältere Anmeldung nicht hat. Unter ⚙ → **Spotify**
einmal ab- und wieder anmelden.

**Wo trage ich den YouTube-Schlüssel ein?** ⚙ → **YouTube** oder die Taste YOUTUBE am PDL-50.

**Home Assistant antwortet nicht.** Unter Systemeinstellungen → Datenschutz & Sicherheit → Lokales Netzwerk **KAYATO
Blood** einschalten. Ist es schon an, einmal aus- und wieder einschalten: Nach einem Update hält macOS die App oft für
eine neue.

**Welche Befehle muss Home Assistant kennen?** Die App schickt gelernte Befehle über `remote.send_command` mit den Geräten
`pd7700`, `gr777` und `z5500`. In Home Assistant werden sie mit `remote.learn_command` unter diesen Namen angelernt:

| Gerät | Befehle |
|---|---|
| `pd7700` | `play`, `pause`, `stop`, `prev`, `next`, `num_1` … `num_9`, `num_10_0`, `num_gt10`, `clr`, `random`, `pgm`, `pgm_call` |
| `gr777` | `eq_onoff`, `mem_a` … `mem_e`, `preset_program`; `…_down` und `…_up` für `b32`, `b63`, `b125`, `b250`, `b500`, `b1k`, `b2k`, `b4k`, `b8k`, `b16k` |
| `z5500` | `power`, `test`, `direct`, `optical`, `coax`, `effect`, `settings`, `mute`; `…_up` und `…_down` für `sub`, `center`, `surround`, `vol` |

**Darf ich Spotify aufnehmen?** Die Bedingungen von Spotify verbieten es. Das Deck ist für eigene Dateien und andere
Quellen gedacht, die du aufnehmen darfst.

**Gibt es eine Version für Windows, Linux oder Intel-Macs?** Nein. Unter Linux laufen nur Tests und Bilder.

**Aktualisiert sich die App selbst?** Nein. Neue Versionen stehen unter [Releases](../../releases).

![Die Einstellungen](docs/images/settings.webp)

## Entwickeln

Das Repository ist ein Blood-Workspace: `workspace.blood` im Hauptverzeichnis nennt das Paket, `app/package.blood`
beschreibt es. Nötig sind [Blood](https://blood-lang.org) 0.0.25 und auf dem Mac die Xcode Command Line Tools.

```
blood pkg fetch
blood test app
blood build kayato.main -o build/kayato --release
tools/bundle.sh
open "build/KAYATO Blood.app"
```

`tools/bundle.sh` macht die App mit der Kennung `local.kayato.stereo.blood`, an die macOS die Freigaben knüpft; deshalb
die App starten, nicht das nackte Programm. `tools/bundle.sh release` macht das Disk-Image, ad hoc
signiert. Bei GitHub werden die Releases mit einer Developer ID signiert und von Apple beglaubigt (`.github/workflows/release.yml`).

Bilder ohne Bildschirm: `KAYATO_TALL=1 KAYATO_ASSETS=$PWD/app/assets build/kayato --headless-render out.png --frames 30`.
`KAYATO_TALL=1` lässt die gemerkten Einstellungen weg; `KAYATO_ZOOM`, `KAYATO_LANG`, `KAYATO_MENU` und `KAYATO_SHOW`
bestimmen, was zu sehen ist. Die Bilder der einzelnen Geräte in dieser Datei sind so entstanden, die übrigen auf einem Mac. Songs, Alben
und Cover darin sind erfunden. `KAYATO_FILES=Ordner` legt beim Start eigene Dateien auf, mit `KAYATO_INTO=cd` oder `deck` in ein
anderes Gerät; `tools/own_files.py` macht dafür ein Album aus stummen Dateien mit Tags.

Wie gleichmäßig es läuft: `KAYATO_WATCH=1` schreibt alle zehn Sekunden, wie oft der Ton leerlief und wie weit die Bilder auseinanderlagen.
Wie lange die Grafikkarte am Plattenspieler arbeitet: `tools/stage_bench.m`, wie es geht, steht am Anfang der Datei.

## Lizenz

[MIT](LICENSE). Das Blood-Icon stammt aus dem [Blood-Projekt](https://github.com/anomalyco/blood) (MIT). Schriften und andere Teile: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Dies ist ein privates
Projekt ohne Verbindung zu den Herstellern der hier genannten Geräte, Dienste und Marken.
