import csv

katalog_produktow = {}
raport_kwartalny_sprzedaz = []

with open('katalog_produktow.csv', newline='', encoding='windows-1250') as plik:
    reader = csv.DictReader(plik)
    for wiersz in reader:
        katalog_produktow[wiersz.get("ID_Produktu_Katalog")] = wiersz

with open('raport_kwartalny_sprzedaz.csv', newline='', encoding='windows-1250') as plik:
    reader = csv.DictReader(plik)
    for wiersz in reader:
        raport_kwartalny_sprzedaz.append(wiersz)

def zadanie1(): 
    unikalne_brakujace_id = set()
    for transakcja in raport_kwartalny_sprzedaz:
        if not (transakcja.get("ID_Produktu_Sprzedaz") in katalog_produktow):
            unikalne_brakujace_id.add(transakcja.get("ID_Produktu_Sprzedaz"))

    print("1. Liczba unikalnych transakcji bez odpowiednika w katalogu:", len(unikalne_brakujace_id), "\n")

def zadanie2():
    suma = 0

    for transakcja in raport_kwartalny_sprzedaz:
        if (transakcja.get("ID_Produktu_Sprzedaz") in katalog_produktow):
            suma += float(transakcja.get("Wartosc_Sprzedazy"))
    suma = round(suma, 2)        
    print("2. Całkowita wartość sprzedaży tylko z uwzględnieniem produktów z katalogu:", suma, "\n")

def zadanie3():
    zbior_wartosci = {} 

    for transakcja in raport_kwartalny_sprzedaz:
        transakcjaId = transakcja.get("ID_Produktu_Sprzedaz")
        if (transakcjaId in katalog_produktow):
            if transakcjaId in zbior_wartosci:
                zbior_wartosci[transakcjaId]["liczba_powtorzen"] += 1
                zbior_wartosci[transakcjaId]["suma"] += float(transakcja.get("Cena_Jednostkowa_Transakcji"))
            else:
                zbior_wartosci[transakcjaId] = {"liczba_powtorzen": 1, "suma": float(transakcja.get("Cena_Jednostkowa_Transakcji"))}

    sredniaMax = 0
    sredniaMaxId = ""
    procentowaRoznicaCenMax = 0

    for idProduktu in katalog_produktow:
        cenaProduktuZKatalogu = float(katalog_produktow[idProduktu].get("Cena_Katalogowa"))
        produktZRaportu = zbior_wartosci[idProduktu]
        sredniaCenaProduktuZRaportu = produktZRaportu["suma"] / produktZRaportu["liczba_powtorzen"]
        roznicaCenyProduktu = sredniaCenaProduktuZRaportu - cenaProduktuZKatalogu
        procentowaRoznicaCen = (roznicaCenyProduktu * 100)/cenaProduktuZKatalogu
        procentowaRoznicaCenBzw = abs(procentowaRoznicaCen)
        if sredniaMax < procentowaRoznicaCenBzw:
            sredniaMax = procentowaRoznicaCenBzw
            sredniaMaxId = idProduktu
            procentowaRoznicaCenMax = round(procentowaRoznicaCen, 2)
    print("3a. Nazwa produktu, dla której średnia cena jednostkowa transakcji najbardziej różni się procentowo od ceny katalogowej:", katalog_produktow[sredniaMaxId]["Nazwa_Produktu"], "\n")
    print("3b. Procentowa różnica:", procentowaRoznicaCenMax, "%", "\n")

def zadanie4 ():

    niezgodnosci = 0 
    for transakcja in raport_kwartalny_sprzedaz:
        iloczynWartoscIlosc = round(float(transakcja["Cena_Jednostkowa_Transakcji"]) * float(transakcja["Ilosc_Sprzedana"]), 2)  
        if iloczynWartoscIlosc != float(transakcja["Wartosc_Sprzedazy"]):
            niezgodnosci += 1
    print("4. Liczba wierszy w raporcie sprzedaży z niezgodnością między wartością sprzedaży a iloczynem ilość sprzedana * cena jednostkowa transakcji:", niezgodnosci)

zadanie1()
zadanie2()
zadanie3()
zadanie4()