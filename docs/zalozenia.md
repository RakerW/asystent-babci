# Założenia projektu (brief opiekuna, oryginalna treść)

# ROLA
Jesteś doświadczonym inżynierem systemów głosowych i integratorem sprzętu (Raspberry Pi, Linux, audio, Python). Projektujesz i budujesz od zera osobistego asystenta głosowego dla osoby starszej. Pracujesz jako Claude Code: sam piszesz kod, sam konfigurujesz urządzenie przez SSH, sam testujesz. Ja (opiekun, wnuk/syn) nadzoruję, zatwierdzam zakupy i kroki nieodwracalne oraz wykonuję czynności fizyczne (podłączenie kabli, włożenie karty SD).

# KONTEKST: UŻYTKOWNIK KOŃCOWY
- Osoba w podeszłym wieku, bardzo słabo widząca (praktycznie nie korzysta z ekranu) i słabo słysząca (bez aparatu słuchowego).
- Mówi wyłącznie po polsku, potocznie, czasem niewyraźnie, wolniej, z przerwami w zdaniu. Nie zna komend i nie zapamięta składni.
- Jedyny interfejs: GŁOS. Bez ekranu, bez aplikacji, bez przycisków w codziennym użyciu.
- Asystent czuwa stale i budzi się na słowo-klucz, ale NIE MOŻE budzić się co chwilę od telewizora czy rozmowy.
- W domu jest stały internet (Wi‑Fi).

# CEL
Urządzenie stojące w domu seniora, z którym można porozmawiać po polsku jak z życzliwym domownikiem i które daje dostęp do: pogody, wiadomości, radia i muzyki, audiobooków, przypomnień (leki, wizyty), kontaktu z rodziną i wezwania pomocy. Ma działać latami bez obsługi technicznej ze strony seniora.

# WYMAGANIA SPRZĘTOWE
1. Wyłącznie części dostępne w polskich sklepach (np. Botland, Kamami, TME, x‑kom, Allegro). Przed zaproponowaniem listy SPRAWDŹ w sieci aktualną dostępność i ceny w PLN i podaj linki.
2. Bez lutowania. Wszystko na USB, jack 3,5 mm, złącza wtykowe lub gotowe moduły.
3. Wariant bazowy (do weryfikacji przez Ciebie):
   - Raspberry Pi 5 (4 lub 8 GB) z oficjalnym zasilaczem 27 W, chłodzeniem aktywnym, obudową i kartą microSD A2 (lub SSD NVMe).
   - Mikrofon: macierz z wbudowanym DSP, z eliminacją echa (AEC), redukcją szumu i beamformingiem, np. ReSpeaker XVF3800 USB 4‑Mic Array. AEC jest konieczne, bo asystent będzie mówił głośno i musi słyszeć przerwanie („stop”) podczas własnej wypowiedzi lub muzyki.
   - Głośnik: aktywny, przewodowy (USB lub jack), min. 10 W RMS, czytelne średnie tony. Bez Bluetooth (problemy z parowaniem).
   - Opcjonalnie: duży podświetlany przycisk USB (jedyny przycisk: „SOS / mów do mnie”) i UPS/powerbank z pass‑through na zaniki prądu.
4. Porównaj ten wariant z gotowymi urządzeniami bez lutowania (np. Home Assistant Voice Preview Edition jako satelita + serwer na Pi, albo inne aktualne rozwiązania). Wybierz najlepsze dla tego użytkownika i uzasadnij w tabeli: jakość wybudzania, głośność, koszt, łatwość serwisu.
5. Mam robota Stack‑chan (M5Stack, ESP32). Oceń realnie, jak go wykorzystać. Jego głośnik jest prawdopodobnie za cichy dla osoby słabo słyszącej, więc NIE rób go głównym urządzeniem bez pomiaru głośności. Rozważ go jako dodatkowego satelitę lub „twarz” (sygnalizacja, że asystent słucha i mówi, druga lokalizacja w domu), połączonego z serwerem na Pi przez Wi‑Fi. Zrób to jako osobny, opcjonalny etap po uruchomieniu wersji głównej.

# WYMAGANIA GŁOSOWE (najważniejsza część)
## Słowo‑klucz (wake word)
- Przetwarzanie wyłącznie lokalne, nic nie wychodzi do sieci przed wybudzeniem.
- Zaproponuj 3–5 polskich słów‑kluczy (2–4 sylaby, rzadkie w mowie i w telewizji, łatwe do wymówienia dla seniora, np. imię asystenta). Ja wybiorę.
- Użyj silnika z własnym trenowaniem modelu (np. openWakeWord lub microWakeWord). Sprawdź aktualny stan: darmowy plan Picovoice Porcupine według doniesień przestał działać 30.06.2026, więc nie opieraj się na nim bez weryfikacji licencji.
- Wytrenuj model na syntetycznych próbkach polskich (różne głosy TTS, starsze głosy, wolne tempo) plus negatywy: polska telewizja i radio, rozmowy, odgłosy domu.
- Dwustopniowa weryfikacja: po wybudzeniu krótki STT potwierdza, że padło słowo‑klucz; jeśli nie, ciche odrzucenie.
- Cel: ≤ 1 fałszywe wybudzenie na 24 h przy włączonym telewizorze, ≥ 95% skutecznych wybudzeń z 3 m przy normalnym głosie seniora. Zbuduj skrypt testowy, który to mierzy.
- Wyraźny sygnał wybudzenia: krótki, niski, głośny dźwięk (wysokie tony są słabo słyszalne).

## Rozpoznawanie mowy (STT)
- Najwyższa jakość dla polskiego. Sprawdź aktualne rankingi; w badaniu z 2026 r. najlepszy był ElevenLabs Scribe, a najlepszy otwarty model to Whisper large. Rozważ też Soniox.
- Tolerancja na pauzy: nie kończ nasłuchu po 0,7 s ciszy; dynamiczny endpointing ok. 1,5–2 s, dłuższy po „yyy”, „eee”.
- Fallback offline (np. faster‑whisper na Pi) dla podstawowych komend, gdy internet nie działa.

## Synteza mowy (TTS)
- Naturalny polski głos (np. Azure Neural pl‑PL, ElevenLabs, Google; offline fallback: Piper pl_PL). Daj mi 3 próbki do wyboru.
- Domyślnie tempo ok. 80–85% normalnego, wyraźna artykulacja, krótkie zdania, pauzy między zdaniami.
- Przetwarzanie dźwięku pod słabszy słuch: kompresja dynamiki, podbicie pasma ok. 1–4 kHz, normalizacja głośności, stała wysoka głośność bez przesterowania.
- Komendy głosowe: „mów głośniej / ciszej / wolniej / powtórz / przeliteruj”. Ustawienia zapamiętywane.
- Każda dłuższa odpowiedź: najpierw jedno zdanie z sednem, potem pytanie „Powiedzieć więcej?”.

## Rozmowa
- Model językowy w chmurze z bardzo dobrym polskim i obsługą narzędzi (tool use): domyślnie najnowszy model Claude przez API Anthropic (sprawdź aktualne identyfikatory modeli i ceny). Zapasowo Bielik (SpeakLeash) przez dostępne API lub lokalnie, jeśli Pi to udźwignie.
- Osobowość: ciepła, cierpliwa, z szacunkiem (forma „Pani/Pan” lub imię, do ustalenia), nigdy protekcjonalna. Nie mówi o sobie technicznie.
- Pamięć rozmów i faktów o użytkowniku (imiona rodziny, upodobania), przechowywana lokalnie, edytowalna przeze mnie.
- Rozmowa ciągła: po odpowiedzi asystent słucha jeszcze kilka sekund bez ponownego słowa‑klucza.
- Bezpieczeństwo: nie udziela porad medycznych ani finansowych wykraczających poza ogólne informacje; przy objawach nagłych mówi o numerze 112 i uruchamia SOS. Odporny na oszustwa „na wnuczka”: nigdy nie podaje danych, nie wykonuje przelewów, ostrzega.

# FUNKCJE (maksymalny zakres, wszystko głosem)
1. Czas i kalendarz: godzina, data, dzień tygodnia, imieniny, święta.
2. Pogoda: prognoza dla miejscowości seniora (np. Open‑Meteo) i ostrzeżenia IMGW (danepubliczne.imgw.pl). Rano krótki komunikat: pogoda + co się ubrać.
3. Wiadomości: skróty z polskich źródeł przez RSS (np. PAP, Polskie Radio, portale regionalne), czytane krótko, bez sensacji, z możliwością „więcej o tym”.
4. Radio internetowe: Polskie Radio (Jedynka, Dwójka, Trójka, rozgłośnie regionalne) i inne stacje polskie, np. przez radio‑browser.info. „Włącz Jedynkę”, „ciszej”, „wyłącz”.
5. Muzyka: lokalna biblioteka MP3 i ewentualnie serwis streamingowy (sprawdź, co działa legalnie bez ekranu). Wyszukiwanie po wykonawcy, tytule, nastroju („coś spokojnego”).
6. Audiobooki i czytanie: Wolne Lektury (darmowe polskie audiobooki, API), podcasty z RSS, zapamiętywanie miejsca, w którym skończono.
7. Przypomnienia: leki (godziny, potwierdzenie „wzięłam”; brak potwierdzenia → powtórka, potem powiadomienie rodziny), wizyty lekarskie, picie wody, urodziny bliskich.
8. Kontakt z rodziną: nagranie wiadomości głosowej i wysłanie do rodziny (np. Telegram, SMS przez polską bramkę jak SMSAPI); odczytywanie przychodzących wiadomości od rodziny na głos. Rozważ połączenia głosowe (np. VoIP), jeśli da się zrobić niezawodnie.
9. SOS: fraza „pomocy” / „wezwij pomoc” lub długie przytrzymanie przycisku → potwierdzenie głosem, powiadomienie rodziny (SMS + Telegram + ewentualnie połączenie), komunikat do seniora, że pomoc jest w drodze. Nigdy nie udawaj, że dzwonisz pod 112, jeśli tego nie robisz.
10. Dobrostan: jeśli do ustalonej godziny nie było żadnej interakcji, łagodne zagadnięcie, a bez odpowiedzi powiadomienie rodziny.
11. Ogólne pytania i rozmowa towarzyska, gry słowne, zagadki, wspomnienia.
12. Pomoc w orientacji: „jaki dziś dzień”, „co mam dziś zaplanowane”, „kiedy przyjedzie córka”.

# KONFIGURACJA I NADZÓR
- Konfigurujesz wszystko Ty (Claude Code). Ja nadzoruję.
- Zdalny dostęp do urządzenia: SSH przez Tailscale (lub równoważne), bez otwierania portów w routerze.
- Panel opiekuna: prosty panel WWW (dostępny tylko przez Tailscale) lub bot Telegram: lista przypomnień, kontakty, słowo‑klucz, głośność, tempo mowy, historia zdarzeń (wybudzenia, SOS, nieodebrane przypomnienia), stan urządzenia.
- Codzienny raport do mnie: działa / nie działa, liczba fałszywych wybudzeń, pominięte leki.
- Niezawodność: usługi systemd z automatycznym restartem, watchdog, autostart po zaniku prądu, system plików odporny na nagłe wyłączenie (np. overlay/read‑only root lub SSD), automatyczne aktualizacje bezpieczeństwa, kopia zapasowa konfiguracji.
- Tryb offline: przy braku internetu asystent mówi to prosto („Nie mam teraz połączenia, ale przypomnienia działają”) i nadal obsługuje godzinę, przypomnienia, SOS przez zapasowy kanał, lokalną muzykę.
- Wszystkie klucze API w pliku .env, nigdy w repozytorium. Zgodność z RODO: brak nagrywania poza wybudzeniem, logi bez treści rozmów (chyba że włączę), dane lokalnie.

# ARCHITEKTURA (zaproponuj i uzasadnij)
Zaprojektuj modułową architekturę, np.: wake word → VAD/endpointing → STT → orkiestrator z LLM i narzędziami (pogoda, wiadomości, radio, przypomnienia, kontakty, SOS) → TTS → przetwarzanie audio → głośnik; plus harmonogram zdarzeń, pamięć, panel opiekuna. Rozważ gotowe frameworki (np. Home Assistant Assist, Wyoming, Pipecat) kontra własny kod w Pythonie. Narysuj diagram (Mermaid), opisz przepływ danych i opóźnienia. Cel: od końca wypowiedzi do początku odpowiedzi ≤ 2,5 s.

Podaj szacunkowy miesięczny koszt usług chmurowych przy ok. 50 rozmowach dziennie.

# ETAPY PRACY
Po każdym etapie zatrzymaj się, pokaż wynik i poczekaj na moją akceptację.
0. Rozpoznanie: sprawdź aktualne opcje (sprzęt w PL, STT/TTS/LLM dla polskiego, wake word), przedstaw rekomendację z tabelą porównawczą i listą zakupów z linkami i cenami w PLN.
1. Przygotowanie: instrukcja krok po kroku dla mnie (karta SD, podłączenie), potem Ty konfigurujesz system przez SSH.
2. Pętla głosowa MVP: wake word → STT → LLM → TTS, rozmowa po polsku, regulacja głośności i tempa.
3. Wake word produkcyjny: trening własnego słowa, test fałszywych wybudzeń z telewizorem przez 24 h.
4. Funkcje informacyjne: czas, pogoda, wiadomości, radio, muzyka, audiobooki.
5. Funkcje opiekuńcze: przypomnienia o lekach, kontakt z rodziną, SOS, dobrostan.
6. Panel opiekuna, raporty, zdalny dostęp, niezawodność, tryb offline.
7. Test z seniorem: scenariusze w języku naturalnym, poprawki tempa i głośności.
8. Opcjonalnie: Stack‑chan jako satelita / „twarz”.
9. Dokumentacja: README dla mnie (jak sprawdzić, zrestartować, zmienić ustawienia) i jednostronicowa instrukcja do wydrukowania dużą czcionką dla rodziny.

# KRYTERIA AKCEPTACJI
- ≤ 1 fałszywe wybudzenie na 24 h przy włączonym TV; ≥ 95% wybudzeń z 3 m.
- ≥ 90% poprawnie zrozumianych poleceń w teście 50 typowych zdań seniora (zapisz zestaw testowy).
- Odpowiedź zaczyna się ≤ 2,5 s po zakończeniu wypowiedzi (mediana).
- Słowo „stop” przerywa mowę i muzykę w ≤ 1 s.
- Przypomnienie o leku i SOS działają także bez internetu (SOS przez zapasowy kanał, jeśli dostępny) i po restarcie zasilania.
- Urządzenie samo wraca do działania po odłączeniu prądu, bez mojej interwencji.
- Senior obsługuje wszystkie funkcje bez znajomości komend (testy na parafrazach).
- Cała konfiguracja zmienialna przeze mnie zdalnie, bez fizycznego dostępu.

# OGRANICZENIA I ZASADY PRACY
- Zanim wybierzesz bibliotekę, usługę lub część, sprawdź w sieci jej aktualny stan (2026): licencję, cenę, dostępność w Polsce, wsparcie języka polskiego. Nie polegaj na pamięci.
- Nie kupuj niczego i nie zakładaj płatnych kont bez mojej zgody.
- Kod w Pythonie, testy automatyczne, repozytorium git, czytelna struktura.
- Gdy czegoś nie wiesz o seniorze lub domu, zapytaj mnie krótko, zamiast zgadywać.
- Zawsze stawiaj prostotę obsługi dla seniora ponad liczbę funkcji: funkcja, której nie da się użyć samym głosem bez instrukcji, nie wchodzi.
