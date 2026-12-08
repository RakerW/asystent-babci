# Przekazanie: stan prac (8.12.2026)

Projekt prowadzony dotąd w sesji Claude Code w chmurze, przeniesiony na komputer opiekuna, żeby Claude mógł
łączyć się z Raspberry Pi przez SSH w sieci domowej.

## Etap 0: zamknięty
Rekomendacja, porównania, lista zakupów, koszty i architektura: `docs/etap0-rozpoznanie.md`.

## Otwarte sprawy
1. **RAM w Pi 4:** opiekun sprawdza (inaczej odczytamy `free -h` po pierwszym uruchomieniu).
2. **Wymiary ReSpeakera:** zdjęcia z linijką (góra, bok, gniazda). Potrzebne do obudowy.
3. **Test głośności Pebble V3:** Pebble zasilane z ładowarki 5 V/2 A, przełącznik gain na „H”, maksymalna
   głośność, odtworzyć `testy/test_glosnosci.wav` (np. przez Bluetooth z telefonu), zmierzyć aplikacją
   (NIOSH SLM / Sound Meter) dB(A) w miejscu głowy Babci. Interpretacja: ≥ 78 dB(A) bez zniekształceń: OK;
   72–78: test z Babcią przy włączonym TV; < 72 lub charczy: kupujemy Edifier R980T. Liczy się też opinia Babci.
4. **Repozytorium git:** zainicjować lokalnie; opcjonalnie prywatne repo na GitHubie jako kopia zapasowa.

## Następny krok: etap 1 (przygotowanie)
Opiekun ma: Pi 4 + zasilacz, ReSpeaker. Potrzebne: microSD ≥ 32 GB (A2), czytnik, Raspberry Pi Imager,
dane Wi-Fi. Plan:
1. Instrukcja dla opiekuna krok po kroku: Raspberry Pi OS Lite 64-bit w Imagerze (sprawdź aktualną wersję),
   ustawienia zaawansowane: nazwa hosta, użytkownik, Wi-Fi, strefa czasowa Europe/Warsaw, układ PL,
   SSH z kluczem publicznym wygenerowanym na komputerze opiekuna.
2. Pierwsze połączenie SSH z komputera opiekuna (Claude Code działa lokalnie w tej samej sieci).
3. Konfiguracja przez SSH: aktualizacje, użytkownik usługi, ReSpeaker (ALSA, `arecord -l`/`aplay -l`),
   test nagrania i odtwarzania przez jack ReSpeakera, odczyt RAM i temperatury.
4. Tailscale i zabezpieczenia na końcu przygotowań, przed wywiezieniem do Babci.
Po etapie 1: zatrzymać się i czekać na akceptację.
