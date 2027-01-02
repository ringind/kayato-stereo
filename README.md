# KAYATO Stereo

**English** · [Deutsch](README.de.md)

A hi-fi stack for the Mac: turntable, equalizer, tuner, CD player, cassette deck, practice player, network player and
amplifier, drawn like real units and connected like real units. A native macOS app. Version 1.1.2.

**A treat for everybody who misses vinyl: put on not just any copy of an album, but [your own pressing](#put-on-your-pressing), with its
sleeve, its labels and its sides. And [in its colour, too](#coloured-vinyl-and-picture-discs).**

**New in 1.1.0:** [take the turntable in your hand](#take-the-turntable-in-your-hand), on the whole screen and in 3D ·
[leaf through your whole collection](#leaf-through-your-whole-collection) · [your own files as whole albums](#your-own-files) ·
[in step with Home Assistant](#in-step-with-home-assistant)

![The PL-333 seen from above on the whole screen, its cover open, a red splatter record on it, golden lights behind](docs/images/3d-black-and-gold.webp)

<a href="https://blood-lang.org"><img src="docs/images/blood-icon.svg" alt="Blood" width="56" align="left" hspace="12"></a>

**Made with [Blood](https://blood-lang.org).** Units, turntable, sound engine and MP3 encoder are written in the
programming language Blood; only a thin layer to macOS is Objective-C and Metal. [How it is built](#architecture)

<br clear="left">

https://github.com/user-attachments/assets/054c372e-cf23-47ab-b56d-1386c6c46225

![The stack on the desktop of a Mac, a red splatter record on the turntable, covers leaning at the wall; albums and covers are made up](docs/images/stack.webp)

## Take the turntable in your hand

A click on **3D**, and the PL-333 floats on the whole screen. Turn it, tilt it, look under its cover or at its back. The record
plays on meanwhile, and the light wanders over the grooves.

- **By hand or as a show.** Drag it in any direction, or let it run to the left, to the right or at random about all axes, at
  1 to 20 turns a minute. Let it go, and it swings out gently.
- **Cover open, cover shut.** At the press of a key, even in the middle of a turn.
- **Your background.** Black, one of the four rooms of the collection, the cover of the record that is on, or a picture of your
  own. Cover and own picture blurred if you like.
- **Acrylic that mirrors.** What stands behind the turntable also shows in its cover, differently at every angle.
- **Only the turntable.** The keys come with a click and leave by themselves after five seconds.

<p>
  <img src="docs/images/3d-own-picture.webp" alt="The turntable tilted to the left, behind its clear cover a picture of one’s own with a guitarist" width="66%">
  <img src="docs/images/3d-mountains.webp" alt="The turntable floats in front of snowy mountains" width="31.8%">
</p>

<sub>These three pictures were taken on an iPad with <a href="https://github.com/Nachklang-io/kayato-homeassistant">KAYATO for Home Assistant</a>; it shows the same 3D model. The next ones are from the Mac.</sub>

![On the Mac: from the side in front of the golden lights, and turned in the record shop](docs/images/3d-mac.webp)

Open it with **3D** in the bar, or with a click on the platter and **Whole screen in 3D…**.

| Hand | What happens |
|---|---|
| Click beside the keys | shows the keys or sends them away |
| Drag, two fingers, arrow keys | turn |
| Rotate / pinch with two fingers | turn about the line of sight / enlarge |
| `1` to `4` | by hand, to the left, to the right, at random |
| `+` `-` | faster, slower |
| `L` or space bar | cover open and shut |
| `B` | backgrounds |
| `0`, double click / `Esc` | usual view / end |

## Coloured vinyl and picture discs

Did yours come in translucent red? With splatter, marbled, half and half? Then that is how it turns on the platter, in 3D,
with light running over the grooves.

![Red with black splatter, blue and white marbled, orange in clear, and a picture disc on the PL-333; album and label are made up for this picture](docs/images/coloured-vinyl.webp)

- **The colour of your pressing.** Choose the pressing that you own, and the record takes the colour and pattern that the
  catalogue describes for it. Clear and translucent vinyl lets the platter shine through.
- **Seven looks.** One colour, marbled, splatter, halves, starburst, a core of another colour, and picture discs with their
  picture over the whole record.
- **Record by record.** If a double album has one red and one blue record, one red and one blue record go on.
- **Quickly found.** Coloured pressings carry a small record in their colour in the list, and **Coloured only** hides the rest.
- **Or mix your own.** **Colour of the vinyl…** in the menu of the platter: 14 colours, any pattern, remembered for good.

The pattern is drawn after the words of the catalogue, and each pressing gets its own; it is no photo of your copy. Most
colours are known to Discogs, for which you need a [free key](#put-on-your-pressing). Without a choice of yours, a record stays black.

## Put on YOUR pressing

You do not just play the album. You put on the record that **you** own, or the one you sold years ago and still miss: the
British first pressing, the Japanese one with its obi, the reissue from the bargain bin.

![Choosing the version of a cover; album and covers are made up for this picture](docs/images/versions.webp)

- **Choose your version.** The app lists the releases of an album with cover, year, country, format and label. Take yours:
  right-click a sleeve at the wall, or open the menu of the platter or the CD tray.
- **Everything of it comes along.** Front and back of the sleeve, inner sleeve and booklet, the real labels on the record,
  the real print on the CD, as far as somebody has scanned them.
- **Side A stays side A.** The titles lie on the sides as on the real record. You turn it over where you used to turn it
  over, and a double album goes on record by record.
- **Maxi singles.** A 12" single goes on as large as an album and turns at 45, with the SPEED switch in its place.
- **It remembers.** Your choice stays for good, also when the sleeve has long left the wall. If you do not choose, the app
  takes the release that shows the most.
- **Look at the sleeve while it plays.** A double click turns to the next picture, the right button fills the whole screen.
- **CDs too.** A disc in its true size, with its own print, comes down into the open drawer before it shuts.

![A CD comes down into the drawer of the PD-7700](docs/images/cd-drawer.webp)

The pictures come from [MusicBrainz](https://musicbrainz.org) and the [Cover Art Archive](https://coverartarchive.org), and
with a free key of your own also from [Discogs](https://www.discogs.com). Is your pressing missing? Add it there, and it can
turn on your platter.

## Leaf through your whole collection

**COVERS** beside the arm opens a window with your sleeves: what you played lately, your favorites and, with a Discogs key,
**My records**: the vinyl and the CDs of your own Discogs collection.

![The crate in the record shop: sleeves to flip through, search and order below](docs/images/collection-crate.webp)

- **Three views.** A crate to flip through, a carousel, and an album flow in which the sleeve in front turns over to its
  titles. A double click beside the sleeves goes on to the next one.
- **Four rooms.** Black and gold, record shop, walnut, light acrylic. In the walnut room the crate is a shelf with the spines
  to you.
- **What you see is what goes on.** Double-click a sleeve and its record goes onto the platter. A record from your collection lies on the platter in exactly your pressing: its colour,
  its labels, its sides. The app finds the album at Spotify by artist and title. If it is not sure, it asks once and
  remembers. What Spotify does not have stays in the row to look at.
- **Quickly found.** Order by artist, title, year or date added, search, or run along the letters.
- **Down to the small print.** On the whole screen you swipe through all pictures of a pressing. For those from the Cover Art
  Archive the scan as it was uploaded is loaded: pinch, turn the wheel or double-click, and read who played the bass.
- **Your label on the record.** A click on the platter, **Choose the picture on the label…**: take any photo of the labels
  that the archives have of this pressing, for each side, or the front or back of the sleeve. It lies in the middle or
  covers the whole record, like a picture disc. The choice is remembered.
- **Every scan there is.** The **i** button tells how many pixels the original has and who shows it. If the front or the
  back was scanned several times, or Discogs and Spotify have it too, swipe up and down through the versions.

<p>
  <img src="docs/images/collection-ring.webp" alt="The carousel in the walnut room" width="49%">
  <img src="docs/images/collection-flow.webp" alt="The album flow in front of light acrylic" width="49%">
</p>

<sub>Albums, artists and covers in these pictures are made up.</sub>

| Hand | In the window | On the whole screen |
|---|---|---|
| `←` `→`, drag or two fingers sideways | leaf through | next picture |
| `↑` `↓`, drag or two fingers up and down | leaf through | next version of the same picture |
| `I`, click on **i** | | size of the original in pixels, source, version |
| Return, double click on a sleeve | put it on | |
| Space, click on the front one | turn it over | |
| `V`, double click beside the sleeves | next view | double click: enlarge |
| `D` / `F` | next design / whole screen | |
| `+` `-` `0`, pinch, wheel | | enlarge, reduce, show all |

**My records** needs a [free key](#put-on-your-pressing) (⚙ → **Covers**) and the switch **Show my collection under
COVERS** there. The app only reads the list, anew every five hours, and does not store it.

### In step with Home Assistant

If [KAYATO for Home Assistant](https://github.com/Nachklang-io/kayato-homeassistant) 0.16.0 or newer runs in your home, both
know the same records:

- **Its albums are here, too.** COVERS gets a list **Home Assistant** with the albums of the library there. They play through
  Spotify; what has no number there is looked for by artist and title.
- **The same favorites everywhere**, in the same order, and the records played lately, wherever you put them on.
- **Chosen once.** Pressing, colour of the vinyl and the pictures on the labels go with the album. Coloured vinyl has the same
  pattern everywhere.
- **Play along.** With the switch **Play along when Home Assistant plays** the turntable shows the record that plays there, at
  the same place, and steers it. It sounds from the speakers there only, and your own record comes back afterwards.

![The albums from Home Assistant as a carousel in the record shop](docs/images/home-assistant-albums.webp)

The newest change wins. Without a connection everything works as before, and the changes follow later. What is on the
platter is shared only while you play along; your choices for the CD player stay on the Mac. It needs the address and the access token under ⚙ → **IR
control**; **Share with KAYATO there** switches it off.

## Your own files

Music that lies on your Mac goes on like any other record: as a whole album, with its names and its cover.

- **Choose files or a folder.** Click the platter and choose **Own audio files as a record…**, or **Own audio files as a CD…** at the
  CD tray, **Own audio files or a saved recording…** at the cassette well, and the **FILE** key on the practice player.
- **The tags tell the rest.** Title, artist, album, year, number, disc and side come from the files: ID3 in MP3, WAV and AIFF, and the
  tags of M4A and FLAC. Files without tags go by their names.
- **With its cover.** The picture inside the files is on sleeve and label; without one, a `cover.jpg` or `folder.jpg` beside them.
- **Cut like a record.** Two short songs make a single, an album fills two sides, a long one takes as many records as it needs.
  If the numbers say `A1` or `B3`, that is how the sides are cut.
- **Everything else, too.** Colour of the vinyl and picture on the label can be chosen; with artist and album in the tags,
  [your pressing](#put-on-your-pressing) as well.

It plays MP3, M4A, AAC, FLAC, WAV, AIFF and CAF. The files stay where they are. At most 99 files or about three hours go in at once.

## Highlights

- **A turntable in 3D.** Modelled down to the arm bearing, lit on the graphics card, moved at every screen refresh. Open
  the cover, lead the arm by hand, and it catches at the beginning of a title.
- **Spotify in every player.** Playlists become records, albums become CDs, songs go into the practice player. The needle
  decides where the song starts.
- **Real signal paths.** Source, record selector, equalizer loop, tone controls, speakers: what you switch is what you
  hear. The sound of other Mac apps can run through the stack too.
- **A cassette deck that records.** Whatever the selector sends becomes an MP3 with 320 kbit/s, by an encoder written in Blood.
- **Practising with A-B loops.** Pitch and tempo apart from each other, for Spotify, your own files and YouTube.
- **Your favorites.** Albums, playlists and songs for turntable and CD player, in your own order or by the alphabet.
- **Records leaning at the wall.** The last ten covers stand beside the stack, true to scale, ready to be put on again.
  A switch under ⚙ → **Covers** puts them away; [COVERS](#leaf-through-your-whole-collection) beside the arm shows many more.
- **It steers real hi-fi units.** Infrared and switched sockets through Home Assistant.
- **One native program.** No server of its own, no data collection. The stack stands on the desktop without a window frame, sharp at every size.

[3D mode](#take-the-turntable-in-your-hand) · [Coloured vinyl](#coloured-vinyl-and-picture-discs) · [Your pressing](#put-on-your-pressing) · [Your collection](#leaf-through-your-whole-collection) · [Home Assistant](#in-step-with-home-assistant) · [Your own files](#your-own-files) · [Highlights](#highlights) · [Units](#units) · [Installing](#installing) · [Permissions](#permissions) · [Architecture](#architecture) ·
[Error handling](#error-handling) · [FAQ](#faq) · [Developing](#developing)

## Units

| Unit | What it does |
|---|---|
| **PL-333** turntable | 3D model on the graphics card. Records from Spotify or from your own files, [whole albums](#your-own-files) with titles and cover; the arm can be led by hand and catches at the beginning of a title |
| **GR-777** equalizer | Ten bands per channel, five memories, double spectrum display; can steer a real unit by infrared |
| **F-550RDS** tuner | Internet radio from the TuneIn directory, 36 station places |
| **PD-7700** CD player | CDs from Spotify or your own files, programme, EDIT for cassettes, RESERVE; can steer a real unit by infrared |
| **CT-737 Mark II** cassette deck | Records what the selector sends as MP3 with 320 kbit/s; Dolby B and C, music search, three kinds of tape |
| **PDL-50** practice player | A-B loop, pitch, tempo, four memories per song; Spotify, your own files, YouTube in the official player |
| **N-737** network player | Spotify with shuffle, repeat, queue, likes and six favourite lists; the cover in large |
| **Z-5500** speakers | The keys of the speakers' remote control by infrared |
| **A-676** amplifier | Inputs, tone controls, speakers A and B, record selector, COMPACT view |

![The open turntable](docs/images/pl-333.webp)

![Equalizer and tuner](docs/images/gr-777-and-f-550rds.webp)

![CD player and cassette deck](docs/images/cd-and-cassette.webp)

![Practice player and network player](docs/images/pdl-50-and-n-737.webp)

![The amplifier in its COMPACT view](docs/images/a-676-compact.webp)

Units can be hidden and moved. A **profile** keeps the whole view: the units and their order, which of them are on, the
size and the place on the screen (keys `1` to `9`; `0` fits the stack to the screen). The last ten records, CDs and
lists lean at the wall beside the stack and can be put on again. Record, disc and cassette lie in their units again
after a restart; nothing starts by itself.

## Installing

You need a Mac with Apple silicon and macOS 15 or later.

1. Download `KAYATO-Blood-1.1.2.dmg` from [Releases](../../releases), open it and drag **KAYATO Blood** onto **Applications**.
2. The app is signed and **notarised by Apple**. On the first start macOS asks whether you want to open an app from the
   internet: choose **Open**.
3. Coming from 1.1.1 or older? Those were signed differently, so macOS asks for the permissions once more.

If you would rather not trust a file from the net, [build the app yourself](#developing).

**Spotify (optional):** you need Spotify Premium and a client ID of your own. Create an app at
[developer.spotify.com](https://developer.spotify.com/dashboard), enter `http://127.0.0.1:8765/` as redirect URI and
enable "Web API". Then ⚙ → **Spotify** → enter the client ID → **Sign in with the browser**.

**YouTube search inside the app (optional):** a key of your own for the YouTube Data API v3 (⚙ → **YouTube**). Without
one the search opens in the browser; a pasted link always works.

## Permissions

macOS asks the first time a function needs one. Everything else works without.

| Function | Permission |
|---|---|
| Mac sound through the amplifier (Spotify with equalizer, effects, recording) | Screen & System Audio Recording → "System Audio Recording Only" |
| AUX on the A-676 (sound card input) | Microphone |
| Infrared, switched sockets, albums and favorites through Home Assistant | Local Network |

What the app keeps stays on the Mac; favorites, records played lately and choices for albums also go to your own Home
Assistant when you share them with KAYATO there:

| What | Where |
|---|---|
| Settings, profiles, lists | `~/Library/Application Support/KAYATO Blood/settings.json` |
| What was shared with Home Assistant, and when | `sync.json` in the same folder |
| Spotify client ID and sign-in | `spotify.json` in the same folder, readable for you only |
| Home Assistant access token, YouTube key, Discogs key | the macOS keychain, nowhere else |
| Recordings | `~/Music/KAYATO Aufnahmen` |

The app has no server of its own and collects nothing. It talks to Spotify, TuneIn and the stations, YouTube and your
Home Assistant, each only when you use it. For real sleeves it sends artist, title and barcode of an album to MusicBrainz
and fetches pictures from the Cover Art Archive; they are kept in `~/Library/Caches/KAYATO Blood`. You can switch that
off under ⚙ → **Covers**. If you enter a Discogs key there, artist and title also go to Discogs when something is missing;
its pictures are not stored. For your own files the archives are asked only when the files have no picture, or when you choose a version. If you show your collection, the app also reads its list there and keeps nothing of it but the
numbers of the releases that you matched with an album.

## Architecture

The app is one process. The state of the whole stack is one value, `rack.Rack`. Every key, click and tick of the clock
is a message; `rack.update` changes the state, `rack.draw` makes the picture from it. Whatever takes time runs in a
thread of its own, and each has a desk, a value behind a lock, where work is put down and results are picked up. So a slow
network never holds up the picture or the sound.

```mermaid
flowchart LR
    user([Clicks, keys, clock]) --> update[rack.update]
    update --> state[(rack.Rack:<br/>state of all units)]
    state --> draw[rack.draw:<br/>fronts, displays, panels]
    state <--> studio{{Studio}}
    state <--> desks{{Desks}}
    state --> stage{{Stage}}
    studio <--> engine[sound: engine, EQ, amplifier]
    studio <--> files[loader · radio · recorder]
    desks <--> net[Spotify · Home Assistant · YouTube<br/>MusicBrainz · Cover Art Archive · Discogs]
    desks <--> painter[painter: fronts, labels, sleeves]
    stage --> metal[turntable: Metal, every screen refresh]
```

**The sound** runs like through cables. In blocks of a few milliseconds, `engine.Engine` makes the sound of each unit,
sends it through the record selector to the deck, and through the input selector, the equalizer loop and the tone controls to the
speakers. The mechanics of a unit (needle, laser, tape) decide what its player plays. With *Mac sound through the amplifier*, a
Core Audio process tap brings in the sound of the other apps at the place of the unit that plays Spotify.

**Spotify** is steered through its Web API: a unit says which song it wishes to hear at which second, and a pilot
(`spotify/steer.blood`) works out the next order. Spotify's own app makes the sound.

**The turntable** is a mesh model lit by a Metal shader. The drawing thread moves a copy of the mechanics ahead
to the moment of each screen refresh, so that arm, platter and cover move evenly even if the window is busy.

| Folder | Content |
|---|---|
| `app/src/rack` | the stack: messages, layout, panels, profiles, what is kept |
| `app/src/tt`, `eq`, `tuner`, `cd`, `deck`, `loops`, `netplay`, `pod`, `amp` | one folder per unit: state, keys, displays |
| `app/src/engine`, `sound`, `mp3`, `tags` | sound engine; the threads around it; MP3 encoder written in Blood; the tags of your own files |
| `app/src/front`, `scene`, `wall` | drawn fronts; 3D model; sleeves at the wall |
| `app/src/spotify`, `radio`, `tube`, `home`, `archive`, `vinyl` | Spotify, TuneIn, YouTube search, Home Assistant, real sleeves, coloured vinyl |
| `app/src/setup`, `words` | the settings file; English and German |
| `app/host/mac` | the thin layer in Objective-C for what Blood cannot reach: sound output and input, decoding, HTTPS, keychain, windows, Metal |
| `app/host/linux` | stand-ins, so that tests and pictures run on Linux |
| `tools` | app bundle and disk image, font generator, checks of shader, graphics card and the line to Home Assistant |
| `.github/workflows` | builds and tests on a Mac at GitHub, has Apple notarise the app, and adds the disk image to a published release |

## Error handling

The rule: the stack goes on playing, the message says what to do, and nothing is tried again endlessly.

- **In the code.** A Blood function that can fail says so in its signature (`fails`), and the caller has to handle it. Helper threads turn failures into a short text on their desk; the
  window shows it in the bar above the stack or in the panel it belongs to.
- **Network.** Requests have time limits. After a failed order to Spotify the next one waits two seconds. Only a pause
  is sent again at once, because a song whose needle is up must not go on.
- **Missing permission.** The function switches itself off and offers to open the right page of System Settings.
- **Settings.** A settings file that cannot be read is not a reason to stop: the app starts with standard values.
  Numbers out of range are brought back into it.
- **Missing files.** If an own file has been moved, its title stays on the record, disc or cassette but is silent.

| Message | Reason and remedy |
|---|---|
| Not signed in to Spotify | ⚙ → Spotify → Sign in with the browser |
| Open the Spotify app on this Mac and play something for a moment | Spotify Connect does not know the device yet. Do what it says, then try again |
| Spotify: sign out and in again, this needs a wider permission | The sign-in is older than the function. Sign out and in once under ⚙ |
| Port 8765 is in use … | Another program uses the port of the sign-in. Quit it during the sign-in |
| Spotify sign-in was refused / took too long | Check client ID and redirect URI, then sign in again |
| TuneIn does not answer / No stream | The directory or the station cannot be reached. Try another station |
| None of these files can be played | The Mac cannot read the format, or the files are protected. Convert them to MP3, M4A or FLAC |
| Only the first files were taken … | More than 99 files or about three hours were chosen. Put on the rest separately |
| Home Assistant not reachable | Check address and network, and the Local Network permission |
| Access token rejected (401) | Create a new long-lived token in Home Assistant and enter it under ⚙ → IR control |
| macOS permission missing … | Allow it in System Settings, then switch the function on again |
| Sound output error … | The output device refused. Choose another one in System Settings or under ⚙ → A-676 SPEAKERS |
| Recording not saved … | Check free space and access to `~/Music/KAYATO Aufnahmen` |

## FAQ

**macOS says the app cannot be opened.** See [Installing](#installing), step 2.

**Spotify plays, but the equalizer does nothing.** Spotify's sound does not run through the stack by itself. Switch on
⚙ → **Sound** → *Mac sound through the amplifier*. Then every app of the Mac runs through it.

**After lifting the needle Spotify plays on for a moment.** Without *Mac sound through the amplifier* the pause has to
travel to Spotify first. With it the stack is silent at once.

**Spotify plays, but I hear nothing.** Look at the A-676: is it on, is the right input chosen, are speakers A or B on? Then check
whether the Spotify app itself is muted.

**LIKE and RECENT on the N-737 do nothing.** They need permissions that an older sign-in does not have. Sign out and in once under ⚙ → **Spotify**.

**Where do I enter the YouTube key?** ⚙ → **YouTube**, or the YOUTUBE key of the PDL-50.

**Home Assistant does not answer.** Switch on **KAYATO Blood** under System Settings → Privacy & Security → Local
Network. If it is on already, switch it off and on again: after an update macOS often takes the app for a new one.

**Which commands must Home Assistant know?** The app sends learned commands through `remote.send_command` with the
devices `pd7700`, `gr777` and `z5500`. Learn them in Home Assistant with `remote.learn_command` under these names:

| Device | Commands |
|---|---|
| `pd7700` | `play`, `pause`, `stop`, `prev`, `next`, `num_1` … `num_9`, `num_10_0`, `num_gt10`, `clr`, `random`, `pgm`, `pgm_call` |
| `gr777` | `eq_onoff`, `mem_a` … `mem_e`, `preset_program`; `…_down` and `…_up` for `b32`, `b63`, `b125`, `b250`, `b500`, `b1k`, `b2k`, `b4k`, `b8k`, `b16k` |
| `z5500` | `power`, `test`, `direct`, `optical`, `coax`, `effect`, `settings`, `mute`; `…_up` and `…_down` for `sub`, `center`, `surround`, `vol` |

**May I record Spotify?** Spotify's terms forbid it. The deck is meant for your own files and other sources you may record.

**Is there a version for Windows, Linux or Intel Macs?** No. On Linux only tests and pictures run.

**Does the app update itself?** No. New versions are under [Releases](../../releases).

![The settings](docs/images/settings.webp)

## Developing

The repository is a Blood workspace: `workspace.blood` in the root names the package, `app/package.blood` describes it.
You need [Blood](https://blood-lang.org) 0.0.25 and, on the Mac, the Xcode command line tools.

```
blood pkg fetch
blood test app
blood build kayato.main -o build/kayato --release
tools/bundle.sh
open "build/KAYATO Blood.app"
```

`tools/bundle.sh` makes the app with the identifier `local.kayato.stereo.blood`, to which macOS ties the permissions;
so start the app, not the bare program. `tools/bundle.sh release` makes the disk image, signed ad hoc.
At GitHub the releases are signed with a Developer ID and notarised by Apple (`.github/workflows/release.yml`).

Pictures without a screen: `KAYATO_TALL=1 KAYATO_ASSETS=$PWD/app/assets build/kayato --headless-render out.png --frames 30`.
`KAYATO_TALL=1` leaves out the kept settings; `KAYATO_ZOOM`, `KAYATO_LANG`, `KAYATO_MENU` and `KAYATO_SHOW` choose what is seen.
The pictures of the single units in this file were made like this, the others on a Mac. Songs, albums and covers in them are invented.
`KAYATO_FILES=folder` puts on your own files at the start, with `KAYATO_INTO=cd` or `deck` into another unit;
`tools/own_files.py` makes an album of silent files with tags for trying.

How evenly it runs: `KAYATO_WATCH=1` prints every ten seconds how often the sound ran dry and how far apart the pictures came.
How long the graphics card works on the turntable: `tools/stage_bench.m`, its first lines say how.

## Licence

[MIT](LICENSE). The Blood icon comes from the [Blood project](https://github.com/anomalyco/blood) (MIT). Fonts and other parts: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). This is a private project without
any connection to the makers of the units, services and marks named here.
