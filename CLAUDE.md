# Asystent głosowy dla Babci: kontekst projektu dla Claude Code

Rozmawiaj z opiekunem **po polsku**. Pełne wymagania opiekuna: `docs/zalozenia.md` (obowiązujące, przeczytaj
przed pracą). Rozpoznanie i decyzje etapu 0: `docs/etap0-rozpoznanie.md`. Stan prac: `docs/PRZEKAZANIE.md`.

## Zasady pracy (z wymagań)
- Pracujemy etapami 0–9; **po każdym etapie zatrzymaj się, pokaż wynik i czekaj na akceptację**.
- Niczego nie kupuj i nie zakładaj płatnych kont bez zgody opiekuna. Kroki nieodwracalne: najpierw zapytaj.
- Przed wyborem biblioteki, usługi lub części sprawdź jej aktualny stan w sieci (licencja, cena, polski).
- Kod w Pythonie, testy automatyczne, git, czytelna struktura. Klucze API tylko w `.env` (nigdy w repo).
- RODO: brak nagrywania poza wybudzeniem, logi bez treści rozmów (chyba że opiekun włączy), dane lokalnie.
- Prostota dla seniora ponad liczbę funkcji: funkcja, której nie da się użyć samym głosem bez instrukcji, nie wchodzi.

## Kluczowe ustalenia (stan na 8.12.2026)
- Senior: Babcia, Warszawa. Zwracamy się do niej „Babciu”. Ma komórkę. Słabo widzi i słabo słyszy.
- Słowo-klucz roboczo: **„Hej, Elka”** (może się zmienić).
- Sprzęt (wariant A): **Raspberry Pi 4** opiekuna (RAM do sprawdzenia, prawdopodobnie 8 GB; Pi 5 8 GB kupujemy
  tylko, jeśli pomiary pokażą potrzebę) + **ReSpeaker XVF3800 USB 4-Mic Array** (dostarczony 8.12) + głośniki:
  najpierw test **Creative Pebble V3** (opiekun ma), a jeśli za cicho, to Edifier R980T.
  Głośnik zawsze przez wyjście jack ReSpeakera (referencja dla AEC).
- Usługi (budżet chmury ≤ 250 zł/mies.): LLM Claude Sonnet 5.5 (`claude-sonnet-5-5`); STT Soniox albo
  ElevenLabs Scribe v2 Realtime (wybór testem na nagraniach Babci); TTS Azure Neural pl-PL (próbki do wyboru);
  offline: openWakeWord, faster-whisper, Piper pl_PL. Konta (Anthropic API, Soniox, Azure) jeszcze niezałożone.
  Subskrypcja claude.ai NIE obejmuje API.
- Powiadomienia rodziny: SMS dla alarmów (SOS, leki, brak kontaktu) + WhatsApp (oficjalne API Meta) lub Telegram
  do codziennych spraw. Decyzja w etapie 5. Nieoficjalnych bibliotek WhatsApp nie używamy.
- Dodatki (UPS, modem LTE dla SOS, przycisk SOS): później, w etapach 5–6.
- Zdalny dostęp: Tailscale (Babcia jest w innej sieci). Konfiguracja u opiekuna, potem wywiezienie urządzenia.
- Obudowa: druk 3D na **Bambu Lab P2S** (256³ mm), PETG, styl „stare radio”, biel i beż, kratka ażurowa art déco.
  Projekt: `hardware/obudowa/stacja.scad` (OpenSCAD, parametryczny, wersja v0). Kształt zależy od wyniku testu
  Pebble: jeśli Pebble zostają, przeprojektować na jedną skrzynkę z głośnikami w środku.

## Struktura
- `docs/`: założenia, raport etapu 0, przekazanie
- `hardware/obudowa/`: projekt obudowy i podglądy
- `testy/test_glosnosci.wav`: szum w paśmie mowy do testu głośności (instrukcja w `docs/PRZEKAZANIE.md`)
