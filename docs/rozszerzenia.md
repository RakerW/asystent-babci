# Rozszerzenia uzgodnione po etapie 0

## Etap 5b: kamera i czytanie na głos (po funkcjach opiekuńczych)
Sprzęt: Raspberry Pi Camera Module 3 (autofokus) na taśmie CSI, kamera w obudowie skierowana w dół
na podkładkę z wyczuwalnymi brzegami. Zdjęcie tylko na polecenie, usuwane po odczycie.
Rozpoznawanie: Claude (vision); offline Tesseract (tylko druk).

Priorytety Babci:
1. **Informacje dla pacjenta (ulotki):** najpierw rozpoznanie leku z pudełka (nazwa, dawka), potem
   pobranie oficjalnej ulotki z Rejestru Produktów Leczniczych (do sprawdzenia: dostęp i format) i czytanie
   wybranych części na żądanie („jak brać”, „skutki uboczne”, „czy mogę z innym lekiem”: tylko treść ulotki,
   bez porad, odesłanie do lekarza lub farmaceuty). Ulotka papierowa jako zapas: strona po stronie.
2. **Wyniki badań:** odczyt wartości i zakresów referencyjnych z wydruku, wskazanie wartości oznaczonych
   przez laboratorium jako poza normą, bez interpretacji medycznej („warto pokazać lekarzowi”).
   Wysłanie zdjęcia rodzinie tylko na wyraźną prośbę Babci.
3. **Fragment gazety lub książki:** odczyt strony lub artykułu z kamery (gazeta złożona do jednej kolumny lub
   strony, książka otwarta: dwie strony). Do dłuższego czytania lepsze audiobooki i teksty (poniżej).

## Audiobooki i książki z pamięcią miejsca (etap 4)
- Źródła: Wolne Lektury (audiobooki czytane przez lektorów, teksty), własne pliki MP3 bez DRM,
  podcasty RSS, książki tekstowe z Wolnych Lektur czytane głosem TTS (gdy brak audiobooka).
  Serwisy z DRM (np. Storytel, Audioteka, Empik Go) nie mają legalnego API, więc do weryfikacji.
- Pamięć: dla każdej książki rozdział i pozycja w SQLite, zapis co ok. 15 s i przy każdym zatrzymaniu.
  Kilka książek „w trakcie” naraz.
- Wznawianie: cofnięcie o ok. 30 s i krótkie przypomnienie („Skończyłaś w rozdziale trzecim…”).
- Polecenia: „czytaj dalej”, „cofnij trochę”, „od początku rozdziału”, „następny rozdział”, „wolniej / szybciej”,
  „głośniej / ciszej”, „o czym była ta książka?”, „wyłącz za pół godziny” (wyłącznik czasowy).
- Przypomnienia o lekach przerywają czytanie, a potem automatycznie je wznawiają.

### Preferencje Babci i serwisy płatne (10.12.2026)
- Gatunki: **klasyka i powieści obyczajowe, tylko po polsku**.
- Kolejność źródeł:
  1. **Wolne Lektury:** darmowa klasyka. Na starcie sprawdzić katalog `/api/audiobooks/` (host zablokowany
     w sesji chmurowej; sprawdzić z komputera opiekuna).
  2. **Kupione pliki MP3 ze znakiem wodnym (bez DRM)**, np. taniaksiazka.pl, Woblink: powieści obyczajowe.
     Legalne do odtwarzania na własnym urządzeniu; pozycja zapamiętywana przez asystenta.
  3. **Storytel** (opiekun ma abonament): brak publicznego API. Oficjalne integracje tylko u partnerów
     (np. Sonos, wymagany plan Unlimited). Nieoficjalne biblioteki łamią regulamin, więc odrzucone.
     Jedyna legalna droga: głośnik Sonos + sterowanie nim z asystenta. Wady: koszt, dźwięk poza ReSpeakerem
     (brak AEC, więc „stop” w trakcie czytania słyszalny gorzej), dodatkowe urządzenie. Decyzja opiekuna.

### Dodawanie kupionych audiobooków (do zrobienia w etapie 4, panel w etapie 6)
Opiekun pobiera plik ze sklepu (zwykle ZIP z plikami MP3) i przekazuje go na urządzenie jednym z trzech sposobów:
1. **Panel opiekuna** (przez Tailscale): „Dodaj książkę”, wybór pliku ZIP/MP3 albo wklejenie linku pobierania.
2. **Pendrive** przy wizycie: włożony do stacji, import automatyczny, Babcia dostaje komunikat.
3. **Folder sieciowy** przez Tailscale (alternatywa dla panelu; Taildrop do sprawdzenia).
Import automatyczny: rozpakowanie, kolejność rozdziałów (tagi ID3 / nazwy plików), pomiar głośności (bez
ponownego kodowania), wpis do biblioteki, komunikat głosowy „Masz nową książkę: …”. W panelu: poprawa tytułu
i autora (tak, jak asystent ma je wymawiać) i usuwanie przesłuchanych książek. Bot Telegram nie nadaje się
(limit rozmiaru plików dla botów).

### Wariant preferowany: biblioteka na NAS opiekuna (ustalone 10.12.2026)
- Na NAS folder `Audiobooki Babci`. Opiekun wrzuca tam kupione książki (jeden podfolder na tytuł).
- NAS i Pi w tej samej sieci Tailscale. NAS: osobny użytkownik **tylko do odczytu** i tylko do tego folderu.
  Tailscale ACL: Pi może łączyć się wyłącznie z NAS-em i wyłącznie po SMB lub NFS.
- **Synchronizacja, nie odtwarzanie na żywo:** Pi co noc (i na żądanie z panelu) kopiuje nowe książki na lokalny
  dysk (rsync/rclone). Babcia słucha z lokalnej kopii, więc działa także, gdy NAS albo internet nie działa.
  Książek w trakcie słuchania nie usuwamy, nawet jeśli znikną z NAS-a.
- Pojemność: karta 64 GB mieści kilkadziesiąt książek. Przy większej bibliotece pendrive albo dysk USB na stałe.
- Do ustalenia: model NAS-a (Tailscale jest dostępny jako pakiet na popularnych NAS-ach, do potwierdzenia
  dla konkretnego modelu).

### Decyzja (10.12.2026): na start pendrive, NAS później
Format pendrive'a: exFAT. Struktura: jeden folder na książkę, `Autor - Tytuł/`, w środku pliki MP3 rozdziałów
(z ZIP-a ze sklepu, rozpakowane albo nie). Po włożeniu: import automatyczny, a na koniec komunikat dla opiekuna:
„Skopiowałam książki, możesz wyjąć pendrive”.

### NAS opiekuna: QNAP (10.12.2026)
Opiekun ma kilka NAS-ów QNAP. Do ustalenia przy wdrożeniu NAS (po pendrive): model, wersja systemu (QTS / QuTS hero),
czy Tailscale już działa na NAS-ie. Plan bez zmian: osobny użytkownik tylko do odczytu, jeden udostępniony folder
`Audiobooki Babci`, nocna synchronizacja na kartę/dysk Pi, Babcia zawsze słucha z lokalnej kopii.
Aktualny stan aplikacji Tailscale i rsync/SMB na QNAP sprawdzić w sieci w momencie wdrożenia.

### Decyzja (11.12.2026): test czytania na kamerce Logitech USB opiekuna
Pierwsze próby etapu 5b robimy na posiadanej kamerce Logitech (USB, UVC, bez sterowników). Docelowo, jeśli
jakość wystarczy, zostaje; jeśli nie, kupujemy Raspberry Pi Camera Module 3 w wersji standardowej (SC0872,
nie NoIR, nie Wide). Do sprawdzenia: model kamerki (autofocus?), ostrość kartki A4 z 30–40 cm, czytelność
drobnego druku ulotki, sposób zamocowania nad podkładką.
