import random
from datetime import datetime, timedelta
import mariadb

conn = mariadb.connect(
    user="root",
    password="",
    host="localhost",
    port=3306,
    database="dostawy")
cursor = conn.cursor()

nazwy_firm = ["Dostawex", "TransPol", "FastShip", "Logistix", "QuickTrans", "SpeedyDelivery", "MegaDostawy", "ExpressWay", "LogixPro", "NextDay", "UltraLog", "HyperTrans", "RapidWay", "BestCargo", "FastLane", "GoShip", "QuickMove", "ExpressCargo", "SuperShip", "TurboTrans", "FlyLog", "ShipFast", "MoveIt", "LightningDelivery", "StormLog", "JetCargo", "FastForward", "RushTrans", "GoGoLog", "ZipShip", "SkyWay", "RoadRunner", "SwiftCargo", "BlinkLog", "FlashMove", "PioneerTrans", "SkyExpress", "SpeedCargo", "AirTrans", "NovaLog"]
miasta = ["Warszawa", "Kraków", "Łódź", "Wrocław", "Poznań", "Gdańsk", "Szczecin", "Bydgoszcz", "Lublin", "Katowice", "Gdynia", "Częstochowa", "Radom", "Sosnowiec", "Toruń", "Kielce", "Rzeszów", "Gliwice", "Zabrze", "Olsztyn", "Białystok", "Opole", "Elbląg", "Gorzów Wlkp.", "Zielona Góra", "Koszalin", "Legnica", "Płock", "Wałbrzych", "Włocławek", "Tarnów", "Chorzów", "Kalisz", "Koszalin", "Słupsk", "Nowy Sącz", "Jelenia Góra", "Konin", "Piła", "Gniezno"]
ulice = ["Aleje Jerozolimskie", "Marszałkowska", "Puławska", "Jana Pawła II", "Grunwaldzka", "Kościuszki", "Mickiewicza", "Długa", "Piotrkowska", "Świętokrzyska", "Targowa", "Wrocławska", "Poznańska", "Gdańska", "Słoneczna", "Leśna", "Kwiatowa", "Szkolna", "Spacerowa", "Królewska", "Zamkowa", "Jagiellońska", "Kościelna", "Parkowa", "Nowowiejska", "Rycerska", "Przemysłowa", "Sportowa", "Dworcowa", "Lipowa", "Modrzewiowa", "Różana", "Polna", "Wiśniowa", "Chopina", "Sienkiewicza", "Reymonta", "Cicha", "Brzozowa", "Sosnowa"]

for _ in range(1,50):
    firma = random.choice(nazwy_firm)
    dostawcy_dane = [(None, firma, random.choice(miasta), random.choice(ulice), str(random.randint(1, 200)), f"info@{firma.lower()}.pl", f"+48 {random.randint(500, 999)}-{random.randint(100, 999)}-{random.randint(100, 999)}")]
    cursor.executemany("INSERT INTO dostawcy (id, nazwa, miasto, ulica, nr_budynku, email, telefon) VALUES (?, ?, ?, ?, ?, ?, ?)", dostawcy_dane)

imiona = ["Jan", "Anna", "Piotr", "Maria", "Krzysztof", "Agnieszka", "Michał", "Ewa", "Tomasz", "Magdalena", "Jakub", "Katarzyna", "Mateusz", "Paulina", "Dawid", "Aleksandra", "Grzegorz", "Monika", "Adam", "Barbara", "Maciej", "Zuzanna", "Szymon", "Natalia", "Łukasz", "Dominika", "Paweł", "Joanna", "Wojciech", "Patrycja", "Bartosz", "Klaudia", "Rafał", "Alicja", "Sebastian", "Karolina", "Adrian", "Julia", "Damian", "Weronika"]
nazwiska = ["Nowak", "Kowalski", "Wiśniewski", "Dąbrowski", "Lewandowski", "Wójcik", "Kamiński", "Zieliński", "Szymański", "Woźniak", "Mazur", "Kaczmarek", "Piotrowski", "Grabowski", "Jankowski", "Pawłowski", "Kwiatkowski", "Zając", "Król", "Wróbel", "Wieczorek", "Jabłoński", "Nowicki", "Rutkowski", "Ostrowski", "Tomaszewski", "Dudek", "Pietrzak", "Walczak", "Michalski", "Wasilewski", "Borkowski", "Czerwiński", "Sikorski", "Malinowski", "Włodarczyk", "Górski", "Sadowski", "Chmielewski", "Laskowski"]

for _ in range(5000):
    imie = random.choice(imiona)
    nazw = random.choice(nazwiska)
    klienci_dane = [(None, imie, nazw, random.choice(miasta), random.choice(ulice), str(random.randint(1, 200)), f"{imie.lower()}.{nazw.lower()}@gmail.com", f"+48 {random.randint(500, 999)}-{random.randint(100, 999)}-{random.randint(100, 999)}")]
    cursor.executemany("INSERT INTO klienci (id, imie, nazwisko, miasto, ulica, nr_domu, email, telefon) VALUES (?, ?, ?, ?, ?, ?, ?, ?)", klienci_dane)

przymiotniki = ["Szybki", "Nowoczesny", "Wytrzymały", "Mały", "Duży", "Ekologiczny", "Solidny", "Tani", "Drogocenny", "Wysokiej jakości", "Ekskluzywny", "Bezpieczny", "Wydajny", "Innowacyjny", "Lekki", "Ciężki", "Cichy", "Głośny", "Inteligentny", "Automatyczny", "Kolorowy", "Nowatorski", "Prosty", "Kompleksowy", "Luksusowy", "Przenośny", "Długowieczny", "Nowoczesny", "Zaawansowany", "Szerokokątny", "Oszczędny"]
kategorie = ["Laptop", "Telefon", "Monitor", "Klawiatura", "Mysz", "Drukarka", "Głośnik", "Mikrofon", "Tablet", "Smartwatch", "Router", "Dysk SSD", "Kamera", "Zasilacz", "Projektor", "Słuchawki", "Pendrive", "Powerbank", "Hub USB", "Klucz sprzętowy", "Stacja dokująca", "Czytnik kart", "Obiektyw", "Karta graficzna", "Kabel HDMI", "Antena WiFi", "Wzmacniacz sygnału", "Bateria", "Lampka LED", "Chłodzenie procesora"]

produkty_dane = [(None, f"{random.choice(kategorie)}",f"{random.choice(przymiotniki)}", random.uniform(10.00, 5000.00), random.randint(1, 100)) for _ in range(1000)]
cursor.executemany("INSERT INTO produkty (id, nazwa,opis, cena, ilosc) VALUES (?, ?, ?, ?, ?)", produkty_dane)

cursor.execute('SELECT id FROM produkty')
istniejace_produkty = [row[0] for row in cursor.fetchall()]

cursor.execute('SELECT id FROM dostawcy')
istniejacy_dostawcy = [row[0] for row in cursor.fetchall()]

cursor.execute('SELECT id FROM klienci')
istniejacy_klienci = [row[0] for row in cursor.fetchall()]

zamowienia_dane = [(None, random.choice(istniejacy_klienci), datetime.now() - timedelta(days=random.randint(1, 365)), random.randint(0, 1)) for _ in range(2000)]
cursor.executemany("INSERT INTO zamowienia (id, id_klienta, data_zamowienia,czy_pierwsze_zamowienie) VALUES (?, ?, ?,?)", zamowienia_dane)

for _ in range(2500):
    imie = random.choice(imiona)
    nazw = random.choice(nazwiska)
    pracownicy_dane = [(None, imie, nazw, f"{imie.lower()}.{nazw.lower()}@firma.com", f"+48 {random.randint(500, 999)}-{random.randint(100, 999)}-{random.randint(100, 999)}")]
    cursor.executemany("INSERT INTO pracownicy (id, imie, nazwisko, email, telefon) VALUES (?, ?, ?, ?, ?)", pracownicy_dane)

cursor.execute('SELECT id FROM pracownicy')
istniejacy_pracownicy = [row[0] for row in cursor.fetchall()]

cursor.execute('SELECT id FROM zamowienia')
istniejace_zamowienia = [row[0] for row in cursor.fetchall()]

elementy_zamowien_dane = [(random.choice(istniejace_zamowienia), random.choice(istniejace_produkty)) for _ in range(3000)]
cursor.executemany("INSERT INTO elementy_zamowienia (id_zamowienia, id_produktu) VALUES (?, ?)", elementy_zamowien_dane)

pracownicy_dostawcow_dane = [(random.choice(istniejacy_pracownicy), random.choice(istniejacy_dostawcy)) for _ in range(2500)]
cursor.executemany("INSERT INTO pracownicy_dostawcow (id_pracownika, id_dostawcy) VALUES (?, ?)", pracownicy_dostawcow_dane)

produkty_dostawcow_dane = [(random.choice(istniejace_produkty), random.choice(istniejacy_dostawcy)) for _ in range(1000)]
cursor.executemany("INSERT INTO produkty_dostawcow (id_produktu, id_dostawcy) VALUES (?, ?)", produkty_dostawcow_dane)

opis_dostaw = ["Mała paczka","Średnia paczka","Duża paczka","Okrągła paczka","Kwadratowa paczka","Porostokątna paczka","Przyjazna środowisku paczka"]
while istniejace_zamowienia:
    liczba = random.choice(istniejace_zamowienia)
    istniejace_zamowienia.remove(liczba)
    status_dostaw_dane = [(liczba, random.choice(['Dostarczone','Przygotowywane','W drodze','Anulowane']), f"{random.choice(opis_dostaw)}", datetime.now() - timedelta(days=random.randint(1, 365)))]
    cursor.executemany("INSERT INTO status_dostaw (id_zamowienia, status, opis, data_dostarczenia) VALUES (?, ?, ?, ?)", status_dostaw_dane)

conn.commit()
cursor.close()
conn.close()
print("Dane zostały dodane.")
