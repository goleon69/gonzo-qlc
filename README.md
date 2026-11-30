<p align="center"><img src="icon.png" width="128" alt="Gonzo"></p>

# Gonzo – controllo vocale per QLC+

**Gonzo** permette di comandare le luci di [QLC+](https://www.qlcplus.org/) con la voce, durante le prove e sul palco.
Dici **"gonzo rosso"**, **"gonzo scena tre"**, **"gonzo spegni tutto"** e Gonzo preme il pulsante giusto della Virtual Console di QLC+.

Di solito i comandi li dà **il batterista**, con un headset.

- **Offline**: il riconoscimento vocale ([Vosk](https://alphacephei.com/vosk/)) gira sul computer, senza internet.
- **In italiano e in inglese**, con parola d'attivazione ("gonzo") e un elenco chiuso di comandi: meno falsi comandi con la band che suona. La lingua si cambia dalla finestra.
- **Gate regolabile**: sotto la soglia Gonzo non ascolta.
- **Finestra di controllo**: microfono, livello, ultimo comando, lista dei comandi ricevuti e pulsanti per inviarli con un clic. Modalità compatta per affiancarla a QLC+.
- **macOS, Windows e Linux**. Gratuito e open source (GPL-3.0).

> **English version below → [English](#english)**

Creato da Leonardo Gon per il light show della sua band.

### Video: come si installa e come si usa

https://github.com/user-attachments/assets/61cbc777-bac3-46ca-8c3e-39bbc1940a4f

---

## 1. Scaricare e installare

Scarica il file per il tuo sistema dalla pagina [**Releases**](../../releases):

| Sistema | File |
|---|---|
| Mac con chip Apple (M1, M2, M3, M4…) | `Gonzo-macOS-AppleSilicon.zip` |
| Mac con processore Intel | `Gonzo-macOS-Intel.zip` |
| Windows 10 / 11 | `Gonzo-Windows.zip` |
| Linux (x86_64) | `Gonzo-Linux-x86_64.tar.gz` |

Non sai che Mac hai? Menu Apple → *Informazioni su questo Mac*: "Chip Apple" oppure "Processore Intel".

### macOS
1. Apri lo zip e trascina **Gonzo** in *Applicazioni*.
2. Primo avvio: macOS avvisa che l'app non è verificata (Gonzo è gratuito e non firmato da Apple). Vai in *Impostazioni di Sistema → Privacy e sicurezza* e premi **Apri comunque**.
   Se invece dice che l'app "è danneggiata", apri il Terminale e scrivi:
   `xattr -dr com.apple.quarantine /Applications/Gonzo.app`
3. Consenti l'accesso al **microfono** quando richiesto.

### Windows
1. Tasto destro sullo zip → *Proprietà* → spunta **Sblocca** → OK. Poi tasto destro → *Estrai tutto*, per esempio in `Documenti\Gonzo`.
2. Avvia **Gonzo.exe**. Se compare "Windows ha protetto il PC": *Ulteriori informazioni* → **Esegui comunque**.
3. Se Gonzo non sente nulla: *Impostazioni → Privacy e sicurezza → Microfono* → consenti l'accesso alle app desktop.

### Linux (sperimentale)
Avvialo da un terminale (il doppio clic sul file di solito non funziona):
```bash
sudo apt install libportaudio2        # libreria audio (Debian/Ubuntu), una volta sola
tar -xzf Gonzo-Linux-x86_64.tar.gz
./Gonzo/Gonzo
```
Su Linux l'interfaccia di Gonzo si apre nel browser; se non si apre da sola, vai su **http://127.0.0.1:8765**. Lascia aperto il terminale; per chiudere usa **Esci** nella pagina.
Richiede Ubuntu 22.04 o più recente (o una distribuzione equivalente).

### Disinstallare
Gonzo non installa nulla nel sistema: basta cancellare l'app e la cartella delle impostazioni.
- **macOS**: Gonzo.app e `~/Library/Application Support/Gonzo`
- **Windows**: la cartella Gonzo estratta e `%APPDATA%\Gonzo`
- **Linux**: la cartella Gonzo estratta e `~/.config/gonzo`

---

## 2. Collegare QLC+

1. **Ingresso OSC** – In QLC+, *Ingressi/Uscite* → Universo 1 → riga **OSC** su `127.0.0.1` → attiva **Input** (porta 7700 per l'universo 1).
2. **Un pulsante per comando** – Nella Virtual Console crea un pulsante per ogni comando e collegalo alla sua funzione (scena, chaser…).
3. **Collega il pulsante a Gonzo** – Proprietà del pulsante → *Controlli esterni* → **Auto Detect**, poi clicca lo stesso comando nella finestra di Gonzo: QLC+ registra il percorso OSC (es. `/gonzo/rosso`).
4. **Modalità** – Usa **Toggle**. Per i colori metti i pulsanti in un **Solo Frame**: un solo colore acceso alla volta.

<p align="center"><img src="screenshot-virtual-console.png" width="420" alt="Virtual Console di QLC+ comandata da Gonzo"></p>
<p align="center"><em>Virtual Console di QLC+ comandata da Gonzo: i pulsanti sono in un Solo Frame, quello verde è attivo ("tutto rosso").</em></p>

---

## 3. Usare Gonzo

<p align="center"><img src="screenshot-gonzo-qlc.png" alt="QLC+ e Gonzo affiancati"></p>
<p align="center"><em>QLC+ a sinistra e Gonzo in versione compatta a destra: "gonzo rosso" ha acceso le luci rosse.</em></p>

- Parla così: **"gonzo" + comando** (es. "gonzo scena due", in inglese "gonzo scene two").
- **Lingua**: scegli Italiano o English dal menu in alto. Il cambio è immediato; i comandi inglesi mandano gli stessi messaggi OSC di quelli italiani, quindi in QLC+ non cambia nulla.
- **Chi parla**: di solito il batterista, con un headset collegato al computer.
- **Microfono**: sceglilo dal menu in alto. Meglio un headset o un microfono vicino alla bocca: il microfono interno del computer sente troppo la band.
- **Gate**: con la band che suona e nessuno che parla, clicca sulla barra del livello poco più a destra di dove arriva. La barra diventa grigia quando il gate è chiuso, verde quando ascolta.
- **Comandi**: lista verde = eseguiti, gialla = scartati perché incerti, grigia = frasi senza comando.
- **Pausa** blocca solo la voce; clic e tastiera funzionano sempre.
- **Compatta** nasconde i pulsanti e dimezza la finestra, per affiancarla a QLC+.

---

## 4. Modificare i comandi

*Modifica comandi…* (su Mac nel menu **Edit**, `Cmd+,`; su Windows e Linux il pulsante **Comandi…**) apre `config.yaml`. Dopo le modifiche riavvia Gonzo.

I comandi sono divisi per lingua. Lo stesso pulsante di QLC+ ha una frase per ogni lingua ma **lo stesso percorso OSC**:
```yaml
language: it                        # lingua all'avvio
languages:
  it:
    wake_word: gonzo
    commands:
      - { say: rosso,      osc: /gonzo/rosso }
      - { say: scena tre,  osc: /gonzo/scena3 }
      - say: [stop, ferma tutto]    # più frasi per lo stesso comando
        osc: /gonzo/stop
  en:
    wake_word: gonzo
    commands:
      - { say: red,          osc: /gonzo/rosso }
      - { say: scene three,  osc: /gonzo/scena3 }
      - { say: stop all,     osc: /gonzo/stop }
```
Usa parole comuni della lingua scelta: le parole che il modello non conosce non verranno mai riconosciute.
Se partono comandi non detti alza `min_confidence`; se ne perde, abbassalo.

Dove si trova `config.yaml`:
- macOS: `~/Library/Application Support/Gonzo/`
- Windows: `%APPDATA%\Gonzo\`
- Linux: `~/.config/gonzo/`

Nella stessa cartella ci sono `settings.json` (microfono, gate, lingua, vista compatta) e `gonzo.log` (utile per capire cosa ha sentito Gonzo).

---

## Licenza

Copyright © 2026 Leonardo Gon.
Gonzo è software libero: puoi ridistribuirlo e modificarlo secondo i termini della **GNU General Public License v3.0** o successiva (vedi [`LICENSE`](LICENSE)). È distribuito senza alcuna garanzia.
Componenti di terze parti: vedi [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).

QLC+ è un progetto indipendente; Gonzo non è affiliato a QLC+.

---
---

<a id="english"></a>

# Gonzo – voice control for QLC+ (English)

**Gonzo** lets you control your [QLC+](https://www.qlcplus.org/) lights with your voice, in rehearsal and on stage.
Say **"gonzo red"**, **"gonzo scene three"**, **"gonzo blackout"** and Gonzo presses the right button on the QLC+ Virtual Console.

Usually the commands are given by **the drummer**, with a headset.

- **Offline**: speech recognition ([Vosk](https://alphacephei.com/vosk/)) runs on the computer, no internet needed.
- **English and Italian**, with a wake word ("gonzo") and a closed list of commands: fewer false triggers while the band is playing. You switch language from the window.
- **Adjustable gate**: below the threshold Gonzo doesn't listen.
- **Control window**: microphone, level, last command, list of received commands and buttons to send them with a click. Compact mode to sit next to QLC+.
- **macOS, Windows and Linux**. Free and open source (GPL-3.0).

Made by Leonardo Gon for his band's light show.

### Video: how to install and use it

https://github.com/user-attachments/assets/0c94a959-ea67-49f3-b06d-92cc14426eb6

## 1. Download and install

Download the file for your system from the [**Releases**](../../releases) page:

| System | File |
|---|---|
| Mac with Apple chip (M1, M2, M3, M4…) | `Gonzo-macOS-AppleSilicon.zip` |
| Mac with Intel processor | `Gonzo-macOS-Intel.zip` |
| Windows 10 / 11 | `Gonzo-Windows.zip` |
| Linux (x86_64) | `Gonzo-Linux-x86_64.tar.gz` |

Not sure which Mac you have? Apple menu → *About This Mac*: "Chip: Apple M…" or "Processor: …Intel…".

### macOS
1. Open the zip and drag **Gonzo** into *Applications*.
2. First launch: macOS warns that the app is not verified (Gonzo is free and not signed by Apple). Go to *System Settings → Privacy & Security* and click **Open Anyway**.
   If it says the app "is damaged" instead, open Terminal and type:
   `xattr -dr com.apple.quarantine /Applications/Gonzo.app`
3. Allow **microphone** access when asked.

### Windows
1. Right-click the zip → *Properties* → tick **Unblock** → OK. Then right-click → *Extract All*, for example to `Documents\Gonzo`.
2. Run **Gonzo.exe**. If "Windows protected your PC" appears: *More info* → **Run anyway**.
3. If Gonzo hears nothing: *Settings → Privacy & security → Microphone* → allow access for desktop apps.

### Linux (experimental)
Start it from a terminal (double-clicking the file usually doesn't work):
```bash
sudo apt install libportaudio2        # audio library (Debian/Ubuntu), once
tar -xzf Gonzo-Linux-x86_64.tar.gz
./Gonzo/Gonzo
```
On Linux the Gonzo interface opens in the browser; if it doesn't open by itself, go to **http://127.0.0.1:8765**. Keep the terminal open; to quit use **Quit** on the page.
Requires Ubuntu 22.04 or newer (or an equivalent distribution).

### Uninstall
Gonzo doesn't install anything in the system: just delete the app and its settings folder.
- **macOS**: Gonzo.app and `~/Library/Application Support/Gonzo`
- **Windows**: the extracted Gonzo folder and `%APPDATA%\Gonzo`
- **Linux**: the extracted Gonzo folder and `~/.config/gonzo`

## 2. Connect QLC+

1. **OSC input** – In QLC+, *Inputs/Outputs* → Universe 1 → **OSC** line on `127.0.0.1` → enable **Input** (port 7700 for universe 1).
2. **One button per command** – In the Virtual Console create a button for each command and link it to its function (scene, chaser…).
3. **Link the button to Gonzo** – Button properties → *External input* → **Auto Detect**, then click the same command in the Gonzo window: QLC+ stores the OSC path (e.g. `/gonzo/rosso`).
4. **Mode** – Use **Toggle**. For colours put the buttons in a **Solo Frame**: only one colour on at a time.

The OSC paths are the same in both languages (they keep their Italian names, e.g. "gonzo red" sends `/gonzo/rosso`), so one QLC+ workspace works whichever language you choose.

## 3. Using Gonzo

- Speak like this: **"gonzo" + command** (e.g. "gonzo scene two").
- **Language**: choose Italiano or English from the menu at the top. The switch is immediate.
- **Who speaks**: usually the drummer, with a headset connected to the computer.
- **Microphone**: choose it from the menu at the top. A headset or a mic close to the mouth works best: the computer's built-in mic hears too much of the band.
- **Gate**: with the band playing and nobody talking, click on the level bar slightly to the right of where it reaches. The bar turns grey when the gate is closed, green when it listens.
- **Commands**: green in the list = executed, yellow = discarded because uncertain, grey = phrases with no command.
- **Pause** blocks only the voice; clicks and keyboard always work.
- **Compact** hides the buttons and halves the window, to sit next to QLC+.

English commands included: blackout, lights on, stop all, red, blue, green, white, amber, scene one … scene ten, next, back, strobe, heads on, heads off, slow, fast, laser off, pause, listen.

## 4. Editing the commands

*Edit commands…* (on Mac in the **Edit** menu, `Cmd+,`; on Windows and Linux the **Commands…** button) opens `config.yaml`. Restart Gonzo after editing.

Commands are grouped by language. The same QLC+ button has one phrase per language but **the same OSC path** (see the example in the Italian section above).
Use common words of the chosen language: words the model doesn't know will never be recognised.
If commands fire that nobody said, raise `min_confidence`; if commands are missed, lower it.

Where `config.yaml` is:
- macOS: `~/Library/Application Support/Gonzo/`
- Windows: `%APPDATA%\Gonzo\`
- Linux: `~/.config/gonzo/`

The same folder holds `settings.json` (microphone, gate, language, compact view) and `gonzo.log` (useful to see what Gonzo heard).

## License

Copyright © 2026 Leonardo Gon.
Gonzo is free software: you can redistribute it and/or modify it under the terms of the **GNU General Public License v3.0** or later (see [`LICENSE`](LICENSE)). It comes with no warranty.
Third-party components: see [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).

QLC+ is an independent project; Gonzo is not affiliated with QLC+.
