# Etap 0: rozpoznanie i rekomendacja (stan na 3.12.2026)

> Ceny pochodzą z wyników wyszukiwarki (zrzuty stron sklepów z różnych dni). W 2026 r. ceny Raspberry Pi
> mocno skakały (podwyżki pamięci DRAM: 8 GB z ~368 zł w X.2025 do ~825 zł w IV.2026). Sklepy botland.com.pl itp.
> nie są dostępne z mojego środowiska, więc **każdą cenę trzeba potwierdzić przy zakupie**.
> Kurs przyjęty do szacunków: 1 USD ≈ 3,65 zł (założenie, nie sprawdzałem).

## 1. Rekomendacja w jednym akapicie

**Wariant A: Raspberry Pi 5 + ReSpeaker XVF3800 USB + przewodowe kolumny aktywne zasilane z gniazdka + własny,
lekki kod w Pythonie.** Głośnik podłączamy do wyjścia jack w samym ReSpeakerze. Wtedy macierz ma sygnał
referencyjny i sprzętowe AEC usuwa głos asystenta i muzykę z mikrofonu, więc „stop” w trakcie mowy działa. Słowo-klucz
trenujemy sami w openWakeWord na polskich próbkach i dokładamy drugi etap weryfikacji (lokalny Whisper). Rozmowa: Claude
przez API. STT: Soniox albo ElevenLabs Scribe v2 Realtime, wybór po teście na nagraniach seniora. TTS: Azure albo Google
albo ElevenLabs, wybór po odsłuchu próbek; offline Piper pl_PL.

### Decyzja opiekuna (3.12.2026)
Priorytet: **najlepsza jakość rozumienia**. Zostaje wariant mieszany: słowo-klucz i weryfikacja lokalnie, a STT, LLM
i TTS w chmurze. Bez internetu urządzenie przełącza się na tryb lokalny (faster-whisper, Piper, lokalne intencje
i ewentualnie mały Bielik). Pełna praca lokalna została odrzucona, bo małe modele na Pi gorzej rozumieją niewyraźną
mowę seniora i gorzej prowadzą rozmowę. Zalecany Pi 5 **8 GB** (zapas na lepszy tryb offline).

**Ustalenia z 3.12.2026:** Warszawa; zwracanie się „Babciu”; senior ma komórkę; słowo-klucz roboczo „Hej, Elka”
(do ewentualnej zmiany); budżet chmury ≤ 250 zł/mies.; start na posiadanym Pi 4, a Pi 5 8 GB kupujemy tylko, jeśli
pomiary pokażą, że Pi 4 nie wystarcza; obudowa drukowana u opiekuna, styl „stare radio”, biel i beż.
Konfiguracja w budżecie: Claude Sonnet 5.5 + Soniox + Azure TTS ≈ 185 zł/mies. Opus 5.5 tylko, jeśli zmierzony
ruch okaże się mniejszy niż w założeniach.

Rozważone i odrzucone gotowe urządzenia: HA Voice PE (słaby głośnik), FutureProofHomes Satellite1.1 (import, słabsze
mikrofony, serwis w USA), ThirdReality Voice/Music Dev Edition (3 W, brak DSP/AEC), Jabra Speak2 75 (drożej, słabsza
muzyka), chińskie gotowe asystenty (brak polskiego). **Wybrany wariant A** + wspólna obudowa (patrz sekcja 3a).

## 2. Porównanie wariantów sprzętowych

| Kryterium | **A. Pi 5 + XVF3800 + kolumny (rekomendowany)** | B. HA Voice Preview Edition (satelita) + Pi 5 z Home Assistant | C. Gotowy głośnik komercyjny (Google/Amazon) |
|---|---|---|---|
| Jakość wybudzania | Dobra: 4 mikrofony, beamforming, AEC, NS w XVF3800. Własne polskie słowo plus weryfikacja STT pozwala celować w ≤1 fałszywe/24 h | Dobra macierz (też XMOS), ale microWakeWord na ESP32 i trening polskich słów to dziś projekty społeczności; oficjalnie openWakeWord „tylko angielski” | Gotowe słowa, nie da się wytrenować własnego |
| Przerwanie „stop” w trakcie mowy/muzyki | Tak: AEC ma referencję, bo dźwięk idzie przez XVF3800 | Częściowo; na zewnętrznym głośniku są zgłaszane szumy i przydźwięk | Tak |
| Głośność / czytelność | Bardzo dobra: kolumny 24 W RMS z gniazdka plus nasza obróbka (kompresja, podbicie 1–4 kHz) | **Słabo**: wbudowany głośnik tylko do komunikatów, jack to wyjście słuchawkowe (zgłaszane „za cicho na max”, przydźwięk) | Średnia, bez kontroli pasma |
| Koszt sprzętu | ~1 270 zł (Pi 4 GB) / ~1 520 zł (Pi 8 GB) | ~1 000 zł (Pi) + ~300–470 zł (Voice PE) + głośnik | Niski |
| Funkcje dla seniora (leki z eskalacją, SOS, „Powiedzieć więcej?”) | Pełna kontrola w kodzie | Możliwe, ale przez automatyzacje HA i własną integrację, więc trudniejsze w utrzymaniu | Brak kontroli nad SOS, eskalacją, pamięcią |
| Łatwość serwisu | Jedno urządzenie, jeden kod, systemd i SSH. Wszystko na USB | Dwa urządzenia, ESPHome + HA + aktualizacje | Brak serwisu, ale brak też dopasowania |
| Prywatność przed wybudzeniem | Lokalnie | Lokalnie | Chmura producenta |

**Wniosek:** B ma ładniejszą obudowę (pierścień LED, przycisk), ale słaby dźwięk dla osoby niedosłyszącej i mniej
kontroli nad rozmową. A jest prostsze w serwisie i daje najlepszy dźwięk. Stack-chan może później pełnić rolę „twarzy”
(sygnalizacja, druga lokalizacja), czyli to, co w B dawał pierścień LED.

## 3. Lista zakupów (wariant A)

| # | Część | Gdzie (link) | Cena orientacyjna | Uwagi |
|---|---|---|---|---|
| 1 | Raspberry Pi 5 **4 GB** (minimum; **zalecane 8 GB**, patrz 1') | [Ceneo](https://www.ceneo.pl/163902694), [Allegro](https://allegro.pl/listing?string=raspberry+pi+5+4gb) | od ~599 zł | W Botland 539,90 zł, ale niedostępne do początku 2027 |
| 1' | albo Pi 5 **8 GB** (zapas na większy model Whisper offline) | [Kamami](https://kamami.pl/en/raspberry-pi-5/1187962-raspberry-pi-5-8gb-ram-24ghz-wifi-dualband-bluetooth-pcie-20-2x-csidsi-2x-usb-30-2x-4kp60-microhdmi-5056561803326.html), [Morele](https://www.morele.net/raspberry-pi-raspberry-board-pi-5-model-b-8-gb-ram-rp-5b-8gb-13247312/) | ~845–863 zł | Bielik lokalnie i tak się na Pi nie zmieści sensownie |
| 2 | Oficjalny zasilacz 27 W USB-C | [Morele](https://www.morele.net/raspberry-pi-raspberry-original-pi-5-power-13191656/), [Botland](https://botland.store/zasilacze-do-raspberry-pi-5/23906-raspberry-pi-27w-usb-c-power-supply-oficjalny-zasilacz-usb-c-51v-5a-do-raspberry-pi-5-bialy-5056561803401.html) | ~55–65 zł | |
| 3 | Raspberry Pi Active Cooler | Botland / Kamami | ~25–35 zł (*niezweryfikowane*) | |
| 4 | Oficjalna obudowa Pi 5 | Botland / Kamami | ~40–50 zł (*niezweryfikowane*) | Z Active Cooler zdejmujemy wentylator obudowy |
| 5 | Karta microSD 64 GB A2 (oficjalna Raspberry Pi lub SanDisk Extreme) | x-kom / Botland | ~40–60 zł (*niezweryfikowane*) | Plus root tylko do odczytu (overlay), dane na osobnej partycji |
| 6 | **ReSpeaker XVF3800 USB 4-Mic Array (z obudową)**, Seeed 101991441 | [Botland](https://botland.com.pl/mikrofony-i-detektory-dzwieku/28171-respeaker-xmos-xvf3800-4-mikrofonowa-matryca-usbi2s-do-rozpoznawania-glosu-ai-seeedstudio-101991441-5904422352950.html), [Elecena (porównywarka)](https://elecena.pl/product/29484262/respeaker-xmos-xvf3800-ai-powered-4-mic-array) | ~250–270 zł | Brać wersję **USB**, nie „z XIAO ESP32S3” ani „Flex” |
| 7 | **Kolumny Edifier R980T** (2.0, 24 W RMS, wejście RCA, zasilanie z gniazdka, bez Bluetooth) | [x-kom](https://www.x-kom.pl/p/518952-glosnik-komputerowe-edifier-r980t-czarne.html) | 229 zł | Alternatywa głośniejsza: [R1280T](https://www.x-kom.pl/p/310126-glosnik-komputerowe-edifier-2.0-r1280t.html), 319 zł. R1000T4 wycofany |
| 8 | Kabel jack 3,5 mm do 2×RCA, 1,5 m | dowolny | ~15 zł | Zwykle jest w zestawie z kolumnami |
| | **Razem (Pi 4 GB)** | | **~1 270 zł** | |

## 3a. Wspólna obudowa (druk 3D), koncepcja „stacji”

Kolumny Edifier zostają nienaruszone (gwarancja, gotowa akustyka, wzmacniacz w kolumnie musi oddychać). Drukujemy
**cokół-stację**, która łączy wszystko w jeden mebel:

```
   ┌────────┐  ┌───────────────┐  ┌────────┐
   │ Edifier│  │ ○ ReSpeaker ○ │  │ Edifier│   ← maskownica z tkaniny, widoczny pierścień LED
   │  lewa  │  │  (moduł hub)  │  │  prawa │
   │ 140 mm │  │  Pi 5 + wiatr.│  │ 140 mm │
   └────────┘  └───────────────┘  └────────┘
 ══════════════ cokół z kanałami na kable ══════════════   ← ~460 × 210 mm, druk w 3 segmentach
              tył: listwa zasilająca, 1 kabel do gniazdka
```

- **Moduł centralny (~160 × 200 × 130 mm):** Raspberry Pi 5 z Active Cooler na wydrukowanych kołkach (bez
  oficjalnej obudowy), otwory wentylacyjne dołem i z tyłu. ReSpeaker na górze, odsprzężony gumą lub pianką od
  drgań głośników, pod perforowaną klapą z tkaniną głośnikową. Pierścień LED widoczny, bo to sygnał „słucham”
  dla rodziny. Miejsce na przycisk 60 mm z przodu (SOS, opcja).
- **Cokół:** dwa „łóżka” pod kolumny R980T (140 × 197 mm, 4,1 kg każda) z gumowymi podkładkami i kanały na kable
  RCA i USB. Wymiary całości ok. 460 × 210 mm, więc druk w 3 segmentach skręcanych śrubami (stół typowej drukarki to
  ~250 mm).
- **Zasilanie:** listwa 3-gniazdowa **bez wyłącznika** (żeby senior niczego przypadkiem nie wyłączył) w tylnej
  wnęce z wentylacją. Bez żadnej przeróbki instalacji 230 V. Na zewnątrz wychodzi jeden kabel.
- **Materiał:** PETG albo ASA (odporność na ciepło z Pi i wzmacniacza). PLA odpada, bo mięknie przy ~55 °C.
- **Bez lutowania:** wkręty samogwintujące do tworzyw zamiast wtapianych wkładek gwintowanych (te wymagają lutownicy).
- **Projekt:** OpenSCAD w repozytorium, parametryczny. Dokładne wymiary ReSpeakera zmierzę po dostarczeniu, bo
  Seeed nie publikuje rysunku otworów dla wersji USB w łatwo dostępnej formie.

Dodatkowe drobne zakupy do obudowy (~80–150 zł, niezweryfikowane): filament PETG lub ASA 1 kg (albo usługa druku),
tkanina głośnikowa, gumowe nóżki i pianka, wkręty do tworzyw M3, krótkie kable USB (kątowy USB-C do Pi), listwa
zasilająca bez wyłącznika.

**Opcjonalne (decyzja później, etap 5–6):**

| Część | Po co | Cena orient. |
|---|---|---|
| Mały UPS z gniazdkami (np. APC Back-UPS 500–700 VA) | Podtrzymuje **Pi, kolumny i router** naraz. Lepsze niż UPS HAT, bo bez głośnika nie ma komunikatu SOS | ~350–500 zł (*niezweryfikowane*) |
| Waveshare UPS HAT (B) dla Pi 5 (pogo-piny, bez lutowania), [Kamami](https://kamami.pl/en/modules/1196968-raspberry-pi-5-18650-battery-ups-hat-51v5a-ups-module-for-raspberry-pi-5.html) | Tylko Pi; ogniwa 18650 wymieniać co ~2 lata | ~150–200 zł + ogniwa |
| Modem USB LTE z SIM (np. Huawei E3372) | **Zapasowy kanał SOS** (SMS przy braku internetu) | ~150–250 zł (*niezweryfikowane*) |
| Duży przycisk USB HID (np. [CompuPhase USB Large Dome Button](https://www.compuphase.com/shop/h0710g.php)) albo zestaw arcade 60 mm z enkoderem USB „zero delay” (wtykany, bez lutowania) | SOS / „mów do mnie” | ~50–200 zł; w PL nie znalazłem gotowego, ładnego przycisku |

## 4. Słowo-klucz

**Stan 2026:**
- Picovoice: darmowy plan wyłączono 30.06.2026 (potwierdzone na [forum HA](https://community.home-assistant.io/t/fyi-picovoice-confirmed-free-tier-accesskeys-will-stop-working-after-june-30-2026/1012744)). Odpada.
- openWakeWord: kod na licencji Apache 2.0. Oficjalnie „tylko angielski”, bo brakuje różnorodnych głosów TTS. Od 2026 r. społeczność trenuje słowa w innych językach na głosach Piper ([notatniki Colab 2026](https://community.home-assistant.io/t/colab-notebooks-to-train-your-custom-openwakeword-or-microwakeword/1026635), [lokalny trening](https://community.home-assistant.io/t/tool-openwakeword-train-train-your-own-wake-words-locally-tts-examples-real-mic-negatives-onnx-tflite-export/1026289)). Polskie głosy Piper istnieją (gosia, darkman, mc_speech).
- microWakeWord: przeznaczony dla ESP32. Oficjalny notatnik się zestarzał. Przyda się w etapie 8 (Stack-chan).

**Plan:** openWakeWord na Pi. Pozytywy: Piper pl_PL ze wszystkimi mówcami, kilka głosów chmurowych (Azure, Google,
ElevenLabs), zmiany tempa (0,7–1,0), wysokości i pogłosu pomieszczenia. **Najcenniejsze: 30–50 prawdziwych nagrań seniora
(nagramy w etapie 3).** Negatywy: wielogodzinne nagrania polskiego radia i TV ze strumieni, polski Common Voice, odgłosy
domu. Drugi etap: po wybudzeniu lokalny Whisper sprawdza 1,5 s audio. Opcjonalny trzeci etap: rozpoznanie głosu seniora,
żeby odrzucać głosy z telewizora. Skrypt testowy: odtwarzanie 24 h nagrań TV, liczenie fałszywych wybudzeń, plus seria
nagranych wywołań z 3 m.

**Propozycje słów (proszę wybrać jedno):**

| Słowo | Sylaby | Za | Przeciw |
|---|---|---|---|
| **„Dobrawo”** | 3 | Bardzo rzadkie w mowie i TV, wyraźne spółgłoski | Trzeba się go nauczyć |
| **„Teodorze”** | 4 | Długie, więc mniej fałszywych wybudzeń. Naturalne wołanie | Może się zdarzyć w filmach |
| **„Hej, Bazyli”** | 2+3 | „Hej” zwiększa odróżnialność. Imię rzadkie | Dwa słowa, trochę dłużej |
| **„Hej, Halszko”** | 2+2 | Ciepłe, staropolskie | Krótsze, więc trochę większe ryzyko fałszywych |
| **„Ignacy”** | 3 | Łatwe do wymówienia | Częstsze niż pozostałe |

Unikałem imion częstych w TV i rodzinie (Basia, Kasia, Bolek…). **Zapytaj seniora, które mu się podoba i które łatwo mu
powiedzieć.** To ważniejsze niż moje tabelki.

## 5. STT (rozpoznawanie mowy)

| Usługa | Polski: dowody | Cena | Uwagi |
|---|---|---|---|
| **Soniox (v5 RT / v6)** | Producent: WER ~1,25% na polskich nagraniach. Nie ma niezależnego testu | ~$0,12/h strumieniowo | Najtańszy; strumień z endpointingiem |
| **ElevenLabs Scribe v2 Realtime** | [Preprint AGH, II.2026](https://arxiv.org/abs/2603.02246): najlepszy na Common Voice PL (3,29%) i w wywiadach medycznych. Na MLS lepszy Whisper | $0,22/h (obniżka w XI.2026, wcześniej $0,39) | Wymienia liczby słownie, co dla nas jest bez znaczenia |
| Azure Speech | Wysoko w tabeli Sonioxa (1,21%) | (nie sprawdziłem) | Opcja, jeśli i tak Azure TTS |
| **Offline: faster-whisper small/base (int8) na Pi** | Whisper large najlepszy z otwartych, ale za wolny na Pi | 0 zł | Tylko podstawowe komendy offline i weryfikacja słowa-klucza |

**Decyzja przez pomiar:** w etapie 2 nagramy ~50 typowych zdań seniora (to jednocześnie zestaw testowy z kryteriów
akceptacji) i przepuścimy je przez Soniox i Scribe. Wygrywa ten z mniejszym błędem znaczeniowym.

**Endpointing:** własny VAD (Silero) na sygnale z XVF3800 plus częściowe wyniki STT. Zdanie wyglądające na pełne:
cisza ~0,9 s. Zdanie urwane albo zakończone „yyy”, „eee”, „i…”, „że…”: do 2,5 s. Twardy limit 2,5 s ciszy.

## 6. TTS (synteza mowy)

| Usługa | Głosy pl-PL | Cena | Uwagi |
|---|---|---|---|
| Azure Neural (np. Zofia, Agnieszka, Marek) | Tak | Nie udało mi się odczytać ceny ze strony (rozliczenie per znak, 0,5 mln znaków/mies. gratis) | SSML: tempo, pauzy, akcent. Bardzo dobre do 80–85% tempa |
| Google Chirp 3 HD | Tak | $30 / 1 mln znaków | Naturalne; mniej kontroli prozodii |
| ElevenLabs (Flash v2.5 / Multilingual) | Tak | ~$0,05 / 1 tys. znaków (Flash) | Najbardziej „ludzkie”; najdroższe przy tej skali |
| **Offline: Piper pl_PL** | gosia, darkman, mc_speech | 0 zł | Fallback i komunikaty przy braku internetu |

**Próbki:** w etapie 2 wygeneruję to samo zdanie (np. przypomnienie o leku) w 3 głosach z obróbką pod słabszy słuch.
Do tego potrzebuję kluczy API, czyli Twojej zgody na założenie kont. Obróbka: filtr górnoprzepustowy ~150 Hz,
podbicie +4–6 dB w paśmie 1–4 kHz, kompresor ~3:1, limiter, normalizacja głośności (EBU R128) i stała wysoka
głośność. Wszystko lokalnie (numpy, scipy albo sox).

## 7. Model językowy

- **Domyślnie Claude Opus 5.5** (`claude-opus-5-5`, najnowszy Opus; $4 / $20 za 1 mln tokenów wej./wyj.). Wysiłek
  „low” dla krótkich, szybkich odpowiedzi. Narzędzia przez tool use. Stały prompt systemowy w cache.
- Tańsze i szybsze odpowiedniki do rozważenia (decyzja Twoja, po pomiarze opóźnień i jakości po polsku):
  **Claude Sonnet 5.5** ($2 / $10) i **Claude Haiku 5.5** ($0,10 / $0,50).
- Proste polecenia („głośniej”, „wyłącz radio”, „która godzina”) rozpozna lokalny parser intencji, bez modelu.
  Jest szybciej, taniej i działa offline.
- **Bielik:** v3.0 11B na licencji Apache 2.0, hostowany m.in. w katalogu Azure AI i w CloudFerro Sherlock. Darmowy
  endpoint NVIDIA dla v2.6 wyłączono w IV.2026. Na Pi 5 model 11B nie działa w użytecznym tempie. **Zapasowo przez API
  hostowane** (do potwierdzenia przy zakładaniu konta).

## 8. Architektura

```mermaid
flowchart LR
  subgraph HW[Sprzęt]
    MIC[ReSpeaker XVF3800<br/>AEC + beamforming + NS] 
    SPK[Kolumny Edifier<br/>z jacka XVF3800]
    BTN[Przycisk USB SOS<br/>opcja]
  end
  subgraph PI[Raspberry Pi 5 - usługi systemd]
    AIN[audio-in 16 kHz] --> WW[openWakeWord<br/>słowo-klucz]
    WW -->|kandydat| VER[weryfikacja<br/>Whisper lokalny]
    VER -->|ok| EP[VAD + endpointing<br/>dynamiczny]
    EP --> STT{STT}
    STT -->|online| CLOUDSTT[Soniox / Scribe]
    STT -->|offline| FW[faster-whisper]
    CLOUDSTT --> ORCH
    FW --> ORCH[Orkiestrator<br/>intencje lokalne + Claude tool use]
    ORCH <--> TOOLS[Narzędzia: czas, pogoda, IMGW, RSS,<br/>radio, muzyka, Wolne Lektury,<br/>przypomnienia, rodzina, SOS]
    ORCH <--> MEM[(Pamięć SQLite<br/>fakty, ustawienia, zdarzenia)]
    SCHED[Harmonogram<br/>leki, poranny komunikat, dobrostan] --> ORCH
    ORCH --> TTS{TTS}
    TTS -->|online| CTTS[Azure / Google / ElevenLabs]
    TTS -->|offline| PIPER[Piper pl_PL]
    CTTS --> DSP[DSP pod słuch<br/>EQ 1-4 kHz, kompresja, limiter]
    PIPER --> DSP
    PLAYER[Odtwarzacz radio/muzyka<br/>mpv] --> MIX[Mikser + ducking]
    DSP --> MIX
    AIN -.->|"stop" podczas mowy| ORCH
    PANEL[Panel opiekuna WWW<br/>+ bot Telegram] <--> MEM
  end
  MIC --> AIN
  MIX --> MIC
  MIC --> SPK
  BTN --> ORCH
  ORCH --> FAM[Telegram / SMSAPI / modem LTE<br/>rodzina]
  TS[Tailscale SSH] --- PI
```

**Dlaczego własny kod, a nie Home Assistant Assist ani Pipecat:** krytyczne są tu rzeczy niestandardowe: dynamiczny
endpointing pod pauzy seniora, „Powiedzieć więcej?”, eskalacja leków, SOS offline i obróbka audio pod niedosłuch.
W HA trzeba by to obchodzić automatyzacjami. Pipecat dokłada warstwę abstrakcji, która przy jednym urządzeniu nie daje
dużo, a utrudnia tryb offline. Bierzemy sprawdzone biblioteki (openWakeWord, silero-vad, faster-whisper, Piper,
anthropic SDK, mpv) i spinamy je w ~kilka tysięcy linii czytelnego Pythona (asyncio) z testami. Do Stack-chana w etapie
8 dołożymy prosty protokół satelity, np. zgodny z Wyoming.

**Budżet opóźnień (od końca mowy do pierwszego dźwięku odpowiedzi):**

| Krok | Czas |
|---|---|
| Decyzja „skończył mówić” (cisza, dynamicznie) | 0,9 s (zdanie pełne) … 2,5 s (z „yyy”) |
| Finalizacja STT (strumień) | ~0,15–0,3 s |
| Claude: pierwszy token (strumień, cache promptu) | ~0,6–1,2 s (do zmierzenia) |
| TTS: pierwszy fragment (strumień, zdanie po zdaniu) | ~0,2–0,3 s |
| DSP i bufor wyjścia | ~0,05 s |
| **Razem (mediana, cel)** | **~2,0–2,5 s** |

Uczciwie: przy wymaganiu „nie ucinaj po 0,7 s” cel 2,5 s jest napięty. Dlatego: (1) od razu po wykryciu końca
wypowiedzi krótki, niski dźwięk „słyszę”; (2) lokalne intencje odpowiadają w <1 s; (3) mierzymy medianę w etapie 2.

## 9. Szacunkowy koszt chmury (~50 rozmów/dzień)

Założenia: 3 tury na rozmowę (4 500 tur/mies.), ~45 s strumienia audio na rozmowę (~19 h/mies.), ~200 znaków
odpowiedzi na turę plus wiadomości i przypomnienia (~1,2 mln znaków TTS/mies.), połowa tur z wywołaniem narzędzia.

| Pozycja | Wariant „premium” | Wariant „zrównoważony” | Wariant „oszczędny” |
|---|---|---|---|
| LLM | Opus 5.5: ~$72 ≈ 265 zł | Sonnet 5.5: ~$36 ≈ 130 zł | Haiku 5.5: ~$2 ≈ 8 zł |
| STT | Scribe: ~$4 ≈ 15 zł | Soniox: ~$2,3 ≈ 8 zł | Soniox: ≈ 8 zł |
| TTS | ElevenLabs Flash: ~$60 ≈ 220 zł | Google Chirp 3 HD: ~$36 ≈ 130 zł | Azure Neural: ≈ 30–50 zł (*cena do potwierdzenia*) |
| SMS (SMSAPI, ~30/mies.) | ~5 zł | ~5 zł | ~5 zł |
| Telegram, Tailscale (plan osobisty) | 0 zł | 0 zł | 0 zł |
| **Razem / mies.** | **~500 zł** | **~270 zł** | **~55–70 zł** |

Warianty można mieszać, np. Opus + Soniox + Azure ≈ 320 zł. Pamięć podręczna dla powtarzalnych zdań TTS obniży koszt
TTS o 20–30%.

## 10. Stack-chan (etap 8, opcjonalny)

Stack-chan bazuje na M5Stack CoreS3 (ESP32-S3, wzmacniacz AW88298, mały głośnik). M5Stack ma gotową konfigurację
ESPHome do roli satelity głosowego. Mocy głośnika nie udało mi się potwierdzić w specyfikacji, a użytkownicy CoreS3 SE
skarżą się na jakość dźwięku. **Plan:** zmierzyć poziom (aplikacja SPL w telefonie, 1 m, ta sama fraza co z kolumn).
Jeśli za cicho, to Stack-chan będzie „twarzą”: mimika „słucham/mówię/myślę” sterowana przez Wi-Fi z Pi, ewentualnie
drugi mikrofon w innym pokoju, a dźwięk zawsze z kolumn.

## 11. Kwestie praktyczne do etapu 1

- **Dostęp SSH:** ta sesja działa w chmurze. Do konfiguracji Pi potrzebny będzie Tailscale (na Pi i tutaj) albo sesja
  Claude Code uruchomiona na Twoim komputerze w tej samej sieci. Ustalimy to w etapie 1.
- Sklepy (botland.com.pl i inne) są zablokowane w sieci tej sesji. Mogę je odblokować w ustawieniach środowiska, jeśli
  chcesz, żebym sam potwierdzał ceny.

## Źródła

- Ceny i dostępność: [Botland XVF3800](https://botland.com.pl/mikrofony-i-detektory-dzwieku/28171-respeaker-xmos-xvf3800-4-mikrofonowa-matryca-usbi2s-do-rozpoznawania-glosu-ai-seeedstudio-101991441-5904422352950.html), [Elecena XVF3800](https://elecena.pl/product/29484262/respeaker-xmos-xvf3800-ai-powered-4-mic-array), [Elecena Pi 5 8 GB (historia cen)](https://elecena.pl/product/28530720/raspberry-pi-5-8gb), [Kamami Pi 5 8 GB](https://kamami.pl/en/raspberry-pi-5/1187962-raspberry-pi-5-8gb-ram-24ghz-wifi-dualband-bluetooth-pcie-20-2x-csidsi-2x-usb-30-2x-4kp60-microhdmi-5056561803326.html), [Morele Pi 5 8 GB](https://www.morele.net/raspberry-pi-raspberry-board-pi-5-model-b-8-gb-ram-rp-5b-8gb-13247312/), [Ceneo Pi 5 4 GB](https://www.ceneo.pl/163902694), [Botland HA Voice PE](https://botland.store/voice-assistants/25872-home-assistant-voice-preview-edition-voice-assistant-nabu-casa-nc-vk-9727-860011789727.html), [x-kom Edifier R980T](https://www.x-kom.pl/p/518952-glosnik-komputerowe-edifier-r980t-czarne.html), [Kamami UPS HAT](https://kamami.pl/en/modules/1196968-raspberry-pi-5-18650-battery-ups-hat-51v5a-ups-module-for-raspberry-pi-5.html), [Waveshare UPS HAT (B)](https://www.waveshare.com/product/raspberry-pi/hats/interface-power/ups-hat-b.htm)
- HA Voice PE, dźwięk: [forum HA, porównanie satelitów](https://community.home-assistant.io/t/voice-satellite-comparison-ha-voice-pe-vs-futureproofhomes-satellite1-vs-seeed-respeaker-xvf3800/1026509), [zniekształcenia](https://community.home-assistant.io/t/voice-pe-distorted-audio/966203), [datasheet](https://voice-pe.home-assistant.io/resources/home_assistant_voice_preview_edition_datasheet_v1_0.pdf)
- Wake word: [Picovoice wyłączenie free tier](https://community.home-assistant.io/t/fyi-picovoice-confirmed-free-tier-accesskeys-will-stop-working-after-june-30-2026/1012744), [HA o wake words](https://www.home-assistant.io/voice_control/about_wake_word), [Colab 2026](https://community.home-assistant.io/t/colab-notebooks-to-train-your-custom-openwakeword-or-microwakeword/1026635), [openwakeword-train](https://community.home-assistant.io/t/tool-openwakeword-train-train-your-own-wake-words-locally-tts-examples-real-mic-negatives-onnx-tflite-export/1026289)
- STT: [preprint AGH 2026](https://arxiv.org/abs/2603.02246), [badanie radiologiczne](https://github.com/kocasp/radiology_asr_research), [Soniox cennik](https://soniox.com/pricing), [Soniox PL](https://soniox.com/speech-to-text/polish), [ElevenLabs cennik API](https://elevenlabs.io/pricing/api), [zmiana ceny Scribe](https://www.usagepricing.com/blueprint/activity/elevenlabs-2026-11-09-scribe-v3-stt-price-cut)
- TTS: [Azure Speech cennik](https://azure.microsoft.com/en-us/pricing/details/speech/), [Google TTS cennik](https://cloud.google.com/text-to-speech/pricing)
- Bielik: [Hugging Face v3.0](https://huggingface.co/speakleash/bielik-11b-v3.0-instruct), [Azure AI katalog](https://ai.azure.com/catalog/models/speakleash-bielik-11b-v3.0-instruct), [NVIDIA v2.6 (wycofany)](https://build.nvidia.com/speakleash/bielik-11b-v2_6-instruct/modelcard)
- Inne: [Wolne Lektury API](https://publicapi.dev/wolne-lektury-api), [OVH SMS cennik (porównawczo)](https://www.ovhcloud.com/pl/sms/prices/), [Stack-chan w HA](https://docs.m5stack.com/en/homeassistant/kit/stackchan), [CoreS3 SE głośnik](https://community.home-assistant.io/t/m5stack-m5cores3-se-with-microwakeword/761965)
