 Projekt Baza Danych - System Dostaw

 Opis projektu

Projekt ma na celu stworzenie systemu zarządzania dostawami, który obejmuje zarządzanie firmami dostawczymi, klientami, pracownikami, produktami oraz zamówieniami. Baza danych wspiera obsługę zamówień, rejestrowanie klientów, zarządzanie pracownikami dostawców oraz kontrolowanie stanów magazynowych.

 Struktura bazy danych

Tabele:
1. dostawcy
   - Zawiera dane firm dostawczych, takie jak nazwa, adres, telefon, email.
   
2. klienci
   - Zawiera dane klientów, w tym imię, nazwisko, adres, telefon, email oraz data pierwszego zamówienia.

3. pracownicy
   - Zawiera dane pracowników (osób odpowiedzialnych za zarządzanie firmami lub zamówieniami), w tym imię, nazwisko, adres, telefon, email.

4. produkty
   - Zawiera dane produktów, w tym nazwę, opis, cenę oraz ilość dostępnych produktów.

5. zamowienia
   - Rejestruje zamówienia dokonane przez klientów, w tym datę zamówienia, wartość oraz informacje, czy jest to pierwsze zamówienie klienta.

6. elementy_zamowienia
   - Określa szczegóły dotyczące zamówionych produktów, w tym ilość, cenę jednostkową oraz odniesienie do zamówienia i produktu.

7. pracownicy_dostawcow
   - Zawiera dane pracowników firm dostawczych, z odniesieniem do konkretnej firmy.
8.produkty_dostawcow
   - Zawiera dane produktów firm dostawczych, z odniesieniem do konkretnej firmy.
9.status_dostaw
   - Zawiera informacje na temat statusu zamówienia, z odniesieniem do konkretnego zamówienia.

Instalacja

1. Zainstaluj system zarządzania bazą danych (MariaDB).
2. W bash'u napisz komendę, która instaluje bibliotekę mariaDB
py -m pip install MariaDB
3.Otwórz MariaDB oraz wykonaj kod SQL zawarty w struktura.sql
4. otwórz system do kompilowania python, potem wpisz w 7 linijce kodu w password="" hasło do logowania użytkownika w bazie danych 
i wykonaj skrypt wgranie_rekordow.py
5.Otwórz MariaDB oraz wykonaj kod SQL zawarty w inne.sql