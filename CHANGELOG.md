# Changelog

## 1.1.2 – 2027-01-02

- The app is signed with a Developer ID and notarised by Apple. It opens without the way through **Open Anyway**
- Because the signature is a new one, macOS asks for the permissions once more after the update

## 1.1.1 – 2027-01-02

- **COVERS** shows the pictures of your own files, too. In 1.1.0 they stood there as plain sleeves with their names

## 1.1.0 – 2027-01-02

- **COVERS** opens a window with all sleeves: what was played lately (up to 80), the favorites, and **My records**, the vinyl and CDs of your own Discogs collection. That needs a Discogs key and the switch **Show my collection under COVERS** (⚙ → **Covers**). The list is only read, anew every five hours, and not stored
- Three views: a crate to flip through, a carousel, and an album flow in which the front sleeve turns over to its titles. Four designs with photorealistic rooms: black and gold, record shop, walnut (a shelf) and light acrylic. View, design, list and order are remembered
- A record from the collection goes on in exactly its pressing. Its album is found at Spotify by artist and title; when that is not certain, the app asks once and remembers. What Spotify does not have stays there to look at
- Order by artist, title, year or date added, search, a strip of letters; mouse, keyboard and trackpad
- The whole screen shows the pictures of the Cover Art Archive as they were scanned, and they can be enlarged with a pinch, the wheel or a double click. For records of the collection it looks for the pictures of exactly this pressing
- A double click on a sleeve in that window puts it on, a double click beside the sleeves changes the view
- The picture on the label can be chosen: a click on the platter, **Choose the picture on the label…**, for each side of the record, from the Cover Art Archive and Discogs. It lies in the middle or covers the whole record. The choice is remembered for the album and its pressing
- Strokes to the side turn the pages on the whole screen
- An **i** button on the whole screen tells the size of the original in pixels, its source and its version. Strokes up and down change between the versions of the front or the back: other scans in the Cover Art Archive, the picture at Discogs, the cover at Spotify
- The turntable's case has the shape of the real one, measured from photos: ends that lean out towards the bottom, an edge cut back at 45 degrees, a base that narrows downwards, and a lower cover whose walls lean in
- **The turntable on the whole screen in 3D** (**3D** in the bar, or a click on the platter): it turns under your hand in every direction, or by itself to the left, to the right or at random about all axes, from 1 to 20 turns a minute. The record plays on, and the cover opens and shuts while it turns. It now has a back and an underside
- Behind it: plain black, the four rooms of the designs, the cover of the record, or a picture of your own; the last two blurred if you like. The acrylic cover mirrors them
- The keys on that screen come with a click beside them and leave after five seconds, so that only the turntable is to be seen
- **In step with the other KAYATO apps** through Home Assistant: when [KAYATO for Home Assistant](https://github.com/Nachklang-io/kayato-homeassistant) 0.16.0 or newer is there, favorites, records played lately and the choices for each album (pressing, colour of the vinyl, pictures on the labels) are the same everywhere. The newest change wins, and changes made without a connection follow later. What is on the platter is shared only while you play along. The switch is under ⚙ → **IR control**
- **Play along when Home Assistant plays** (⚙ → **IR control**, off at first): while music plays there, the turntable shows the same record at the same place, with arm, cover and hands, and steers it. It sounds from the speakers there only; your own record comes back afterwards
- Every record can carry the front or the back of its sleeve as a label or as a picture over the whole disc, playlists and songs too, and also with the real sleeves switched off. A colour that was set by hand stays when another pressing is chosen
- The pattern of coloured vinyl is the same in all KAYATO apps
- **COVERS** shows the albums from Home Assistant in a list of their own while it answers. They play through Spotify
- **Your own files as whole albums**: choose files or the folder of an album for the turntable, the CD player, the deck or the practice player. The app reads their tags (MP3, M4A, FLAC, and ID3 in WAV and AIFF): title, artist, album, number, disc and side, and the picture inside, or a `cover.jpg` or `folder.jpg` beside them. The picture is on sleeve and label, the titles are in their order, and a long album takes as many records as it needs. The colour of the vinyl and the picture on the label can be chosen as for any other record, and with artist and album in the tags the real sleeve, too
- The sleeves at the wall are switched under ⚙ → **Covers**; COVERS did that before

## 1.0.0 – 2026-12-29

- The turntable asks less of the graphics card: while a record turns, the shadows and everything that rests are taken from the last picture, and only the record, the arm and the cover are drawn anew. That leaves room for even pictures on fast screens
- `tools/stage_bench.m` measures on a Mac how long the graphics card works on a picture

## 0.9.10 – 2026-12-29

- Swirl and splatter together: "Oxblood And Orange Swirl w/ Mustard Splatter" is drawn as two colours that flow into each other, with drops of the third on top. Until now the second colour became drops, too
- Splatter looks like the real thing: thin, pale rays that start at the label, with a drop at the end, dense inside and rare outside, instead of big spots all over the record
- The colours of the vinyl come out as they are named; middle tones were too light
- `KAYATO_WATCH=1` also says how long the graphics card worked on a picture and whether the turntable keeps to 60 a second

## 0.9.9 – 2026-12-29

- Maxi singles: when the release that the sleeve comes from is a 12" single, a large record goes on the platter and turns at 45. Size and speed come from Discogs; MusicBrainz knows the size only, there the speed is concluded from the number of songs. Albums cut at 45 turn at 45 too. A record that plays is changed only after the arm has gone home
- The turntable draws each picture for the moment at which the screen shows it, in even steps. Until now it drew for the moment at which its thread woke up, which made picture discs tremble now and then
- When the graphics card is too busy for as many pictures as a fast screen can show, the turntable goes down to an even 60 a second by itself, and tries again later
- The grooves of the records look even and finer: no blotches in the shine, no false pattern on coarse screens
- COVERS on the turntable, below TITLE, shows and hides the covers at the wall
- `KAYATO_WATCH=1` counts every picture that missed a refresh, not only those later than 25 ms

## 0.9.8 – 2026-12-29

- Coloured vinyl: a record takes the colour of the pressing that was chosen for it, as Discogs or MusicBrainz describe it: one colour, translucent, marbled, with splatter, in halves, as a starburst or with a core of another colour. An album of several records has each in its own colour. Picture discs show their picture over the whole record. The pattern is made up after the words, each pressing has its own; a pressing that was not chosen by hand stays black
- **Choose the version of the cover…** marks coloured pressings with a small record and can show only these. It looks at up to 500 releases at Discogs instead of 50
- **Colour of the vinyl…** in the menu of the platter: any colour and pattern by hand, kept for good
- Favorites for the turntable and the CD player, apart for albums, playlists and songs: the heart beside an entry or in the menus of platter and tray, the list under **Favorites** in the Spotify panel. In your own order, A to Z or Z to A

## 0.9.7 – 2026-12-29

- The version of a cover can be chosen: **Choose the version of the cover…** in the menu of the platter, of the CD tray, and of the right button on a sleeve at the wall. It shows the releases of the album with pictures, year, country, format and label, and Spotify's cover. The choice counts for sleeve, labels and the print of the CD, and is kept for good; "Chosen automatically" leads back
- CDs lie in the tray in their true size with their real print, or as bare silver discs with their name. The drawer comes out over the unit below it, with its hollow and the clamp's opening
- A disc comes down into the open tray and leans back as it does, before the drawer shuts; the one before it is lifted out first

## 0.9.6 – 2026-12-29

- Discogs as a second source for sleeves, labels and the sides of a record: with a free key of your own (⚙ → **Covers**) it is asked when MusicBrainz does not answer or something is missing there. Its name stands beside its data and leads to its page; its pictures are not stored
- When MusicBrainz is busy, this is no longer taken for "nothing found": the app asks again later, and a sleeve that was found stays. Sleeves that were missed that way are looked up once more

## 0.9.5 – 2026-12-29

Records from Spotify get their real sleeves, labels and sides.

- For every album and single the app looks at MusicBrainz for a release of which the Cover Art Archive shows as many sides as possible: front, back, both labels, or the print of the CD. Without pictures there, Spotify's cover stays
- The titles lie on side A and B as on the real record. An album of several records is put on record by record; titles that the record does not have stay off it
- A double click on the sleeve in front turns to its next picture, the right button offers the picture on the full screen
- Can be switched off in the settings under "Covers"

## 0.9.4 – 2026-12-28

- A needle that is set down and lifted again quickly no longer leaves the song running in Spotify: the app checks that Spotify is really quiet, and pauses it again if the song began late

## 0.9.3 – 2026-12-28

- The settings show the version at the top; a click opens the page with what is new. Below it is the link to the source on GitHub

## 0.9.2 – 2026-12-28

The sound no longer breaks off while the Mac is busy with other things.

- The sound thread runs with a fixed share of time and has 64 ms in hand; opening devices has a thread of its own
- The units catch up after a pause, so that Spotify is not set to another place because of it
- Radio keeps up to twenty seconds in hand, and a larger cushion after a station ran dry
- Settings are written, and sound that is no longer used is freed, outside the window's thread
- The system does not slow the app down while it plays covered by other windows
- `KAYATO_WATCH=1` prints every ten seconds how evenly sound and pictures came

## 0.9.1 – 2026-12-27

Less work for the Mac.

- The turntable is drawn in the pixels of the screen instead of four times as many; edges and grooves stay smooth
- New in the settings: at most 60 pictures a second for the turntable
- The turntable is not drawn while nobody can see the window
- The spectrum of the GR-777 takes far less computing, and none in silence

## 0.9.0 – 2026-12-27

First public version: the whole stack as a native app in Blood.

- PL-333, GR-777, F-550RDS, PD-7700, CT-737, PDL-50, N-737, Z-5500 and A-676
- Spotify in every player, internet radio, own files, YouTube in the official player, recording as MP3
- Mac sound through the amplifier, AUX input, infrared through Home Assistant
- Profiles with units, power, size and place on the screen
- Record, disc and cassette lie in their units again after a restart
- English and German
