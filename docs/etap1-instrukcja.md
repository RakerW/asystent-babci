# Etap 1, część A: karta SD i podłączenie (dla opiekuna)

## 1. Nagranie karty
1. Zainstaluj **Raspberry Pi Imager 2.x** (raspberrypi.com/software).
2. Włóż kartę microSD (zostanie skasowana).
3. Wybierz: **Raspberry Pi 4** → *Raspberry Pi OS (other)* → **Raspberry Pi OS Lite (64-bit)** → swoja karta.
4. Ustawienia:
   - nazwa hosta `asystent-babci`
   - strefa `Europe/Warsaw`, klawiatura `pl`, kraj `PL`
   - użytkownik `asystent` + hasło (zapisz je)
   - Wi-Fi: Twoja sieć domowa
   - SSH włączone, logowanie hasłem (później Claude przestawi na klucz)
   - Raspberry Pi Connect wyłączone
5. Zapisz i poczekaj na weryfikację.

## 2. Podłączenie (zasilanie na końcu)
1. Karta do Pi.
2. ReSpeaker do **czarnego** portu USB 2.0 (niebieskie USB 3.0 zakłócają Wi-Fi).
3. Pebble V3: jack 3,5 mm do **wyjścia słuchawkowego ReSpeakera**; USB-C Pebble do osobnej ładowarki 5 V/2 A
   (nie do Pi); przełącznik gain na „H”; głośność ok. połowy.
4. Zasilacz Pi.
5. Odczekaj 3–5 minut.

## 3. Sprawdzenie
W PowerShell: `ping asystent-babci.local`. Jeśli nie odpowiada, odczytaj adres IP urządzenia `asystent-babci`
w panelu routera. Jeśli Pi w ogóle nie dołącza do sieci, nagraj kartę ponownie najnowszym Imagerem
(zgłaszano błąd, przez który zapisywała się tylko nazwa hosta).

## 4. Dalej
W Claude Code na komputerze, w folderze projektu:
> Kontynuujemy projekt asystenta dla Babci. Przeczytaj CLAUDE.md i docs/PRZEKAZANIE.md. Karta nagrana,
> Pi podłączone, użytkownik `asystent`, host `asystent-babci.local` (albo IP). Przeprowadź etap 1:
> konfigurację przez SSH.
