#import "common.typ": *
#show: notes.with(9, "Odtwarzanie spójnego obwodu")
= Model w postaci binarnego układu równań liniowych
Uszkodzona ścieżka może mieć jeden z sześciu kształtów. Dla $d$ uszkodzonych pól sprawdzenie wszystkich przypisań wymagałoby rozpatrzenia nawet $6^d$ możliwości. Zamiast kształtu reprezentujemy każde pole za pomocą czterech zmiennych binarnych $N_(x,y), E_(x,y), S_(x,y), W_(x,y)$ o wartościach ze zbioru ${0,1}$, określających obecność połączeń w poszczególnych kierunkach. Każda ścieżka ma dokładnie dwa połączenia, zatem
$ N_(x,y)+E_(x,y)+S_(x,y)+W_(x,y)=2. $
Sąsiednie pola muszą być zgodne co do wspólnego połączenia:
$ E_(x,y)=W_(x+1,y), quad S_(x,y)=N_(x,y+1). $
Równości obowiązują wszędzie tam, gdzie oba pola istnieją. Dla przeszkód ustalamy wszystkie cztery zmienne na zero zamiast nakładać warunek dwóch połączeń. Połączenia wychodzące poza planszę również mają wartość zero, a nieuszkodzone ścieżki wyznaczają wartości zmiennych zgodnie ze swoim kształtem.

Otrzymujemy układ równań liniowych $A z=b$, gdzie $z in {0,1}^n$. Zwykła eliminacja Gaussa nad liczbami rzeczywistymi zachowuje równania, ale nie wykorzystuje bezpośrednio binarnej dziedziny zmiennych. Szczególna struktura układu pozwala na prostsze wnioskowanie.
= Lokalna propagacja ograniczeń
Niech $p$ oznacza liczbę połączeń o znanej wartości jeden, a $u$ liczbę połączeń o nieznanej wartości. Po podstawieniu znanych wartości otrzymujemy
$ sum_(i=1)^u z_i=2-p. $
#lemma("Skrajne wartości sumy")[Suma $u$ zmiennych binarnych może być równa $r$ tylko wtedy, gdy $0<=r<=u$. Jeżeli $r=0$, wszystkie zmienne są zerami; jeżeli $r=u$, wszystkie są jedynkami.]
#proof[Każdy składnik należy do przedziału od zera do jednego. Osiągnięcie którejkolwiek granicy sumy wymaga osiągnięcia odpowiedniej granicy przez każdy składnik.]
Jeżeli $0<2-p<u$, samo równanie nie wyznacza żadnej z pozostałych zmiennych: dla każdej z nich istnieją przypisania spełniające równanie zarówno z wartością zero, jak i jeden. Równości między sąsiadami pozwalają przenosić znane wartości oraz wykrywać sprzeczności.

Implementacja wielokrotnie przegląda planszę, stosując obie reguły aż do osiągnięcia punktu stałego. Każde skuteczne wnioskowanie zastępuje niewiadomą ustaloną wartością, więc proces kończy się po co najwyżej $4v$ przypisaniach, gdzie $v$ jest liczbą pól ze ścieżkami. Każda dedukcja zachowuje zbiór dopuszczalnych uzupełnień. Pole o wszystkich ustalonych zmiennych ma dokładnie dwa połączenia, a więc jednoznacznie określony kształt.

W części pierwszej sumujemy koszty pól wyznaczonych w punkcie stałym. Dla kosztu bazowego $c(P)$ pola $P=(x,y)$ jego wkład wynosi $c(P)(1+y+1000x)$. Przeszkody i nierozstrzygnięte pola nie wnoszą kosztu. Propagacja lokalna nie jest ogólną metodą wykrywania wszystkich zmiennych przyjmujących tę samą wartość we wszystkich dopuszczalnych rozwiązaniach.
= Spójność globalna
W części drugiej wymagamy jednego zamkniętego obwodu przechodzącego przez wszystkie ścieżki. Interpretujemy pola niebędące przeszkodami jako wierzchołki nieskierowanego grafu siatkowego, a obecne połączenia jako krawędzie. Pełne przypisanie spełniające lokalne ograniczenia wyznacza podgraf rozpinający, w którym każdy wierzchołek ma stopień dwa.
#lemma("Rozkład na cykle")[Każdy skończony prosty graf nieskierowany, którego wszystkie wierzchołki mają stopień dwa, jest sumą rozłącznych cykli.]
#proof[Zaczynamy w dowolnym wierzchołku i przechodzimy po krawędziach bez natychmiastowego cofania się. Skończoność grafu wymusza powtórzenie wierzchołka, a więc powstanie cyklu. Każdy wierzchołek cyklu ma już dwie incydentne krawędzie, więc żadna krawędź nie może prowadzić poza cykl. Powtarzamy rozumowanie dla pozostałych wierzchołków.]
Poszukiwane spójne uzupełnienie jest zatem cyklem Hamiltona grafu dostępnych pól, uwzględniającym ustalone połączenia.
#proposition("Przedwczesne zamknięcie cyklu")[Jeżeli dodanie krawędzi do grafu ustalonych połączeń zamyka cykl w składowej zawierającej mniej niż wszystkie wierzchołki, krawędź ta nie może należeć do poprawnego spójnego uzupełnienia.]
#proof[Każdy wierzchołek powstałego cyklu wykorzystał już obie dopuszczalne krawędzie. Nie można połączyć cyklu z żadnym wierzchołkiem spoza niego. Ponieważ istnieją wierzchołki poza składową, jeden obwód rozpinający jest niemożliwy.]
Po lokalnej propagacji graf ustalonych połączeń ma maksymalny stopień dwa. Jego składowe spójności reprezentujemy za pomocą struktury zbiorów rozłącznych (union-find). Dodanie krawędzi między wierzchołkami o tym samym reprezentancie zamyka cykl; rozmiar składowej rozstrzyga, czy jest to dopuszczalne. Implementacja odtwarza strukturę na podstawie bieżącego przypisania, odrzuca istniejące przedwczesne cykle i ustala na zero niewiadome krawędzie, które by je zamknęły. Łączenie według rozmiaru oraz skracanie ścieżek przez wskazywanie dziadka przyspieszają wyszukiwanie reprezentantów.

Naprzemiennie stosujemy propagację lokalną i wnioskowanie na podstawie cykli aż do wspólnego punktu stałego.
= Przeszukiwanie z nawrotami
Propagacja nie musi wyznaczyć wszystkich zmiennych. Wybieramy niewiadome połączenie, próbnie przypisujemy mu jeden i rekurencyjnie propagujemy ograniczenia. Jeżeli gałąź prowadzi do sprzeczności, przywracamy poprzednie przypisanie i próbujemy zera. Preferujemy pole o najmniejszej liczbie niewiadomych połączeń. Po lokalnej propagacji dwa jest najmniejszą możliwą dodatnią liczbą niewiadomych, więc znalezienie takiego pola kończy wybór.
#proposition("Poprawność i zupełność")[Przy poprawnych ograniczeniach początkowych przeszukiwanie znajduje spójne uzupełnienie, jeżeli takie istnieje.]
#proof[Reguły propagacji odrzucają jedynie przypisania niezgodne z poprawnym uzupełnieniem. Każde pozostałe rozwiązanie przypisuje wybranej zmiennej zero lub jeden, więc obie gałęzie wyczerpują możliwości. Liczba niewiadomych ściśle maleje wzdłuż każdej gałęzi, co gwarantuje zakończenie. W zaakceptowanym liściu spełnione są wszystkie ograniczenia stopnia i sąsiedztwa, a żadna właściwa składowa nie tworzy cyklu. Z lematu o rozkładzie na cykle wynika, że otrzymany graf jest jednym cyklem rozpinającym.]
Algorytm zwraca pierwsze poprawne uzupełnienie; nie dowodzi jego jednoznaczności ani nie minimalizuje kosztu druku wśród wielu rozwiązań.
= Złożoność
Niech $g$ będzie liczbą pól planszy, a $k$ liczbą początkowo nieznanych połączeń nieskierowanych. Jeden lokalny przebieg zajmuje $O(g)$ czasu, a podczas monotonicznej propagacji może wystąpić co najwyżej $O(g)$ przebiegów zmieniających przypisanie. Odtworzenie zbiorów rozłącznych zajmuje zamortyzowany czas $O(g alpha(g))$ na przebieg, gdzie $alpha$ oznacza odwrotność funkcji Ackermanna. Łącznie w trakcie dochodzenia do punktu stałego występuje co najwyżej $O(g)$ przebiegów zmieniających przypisanie, co daje oszacowanie $O(g^2 alpha(g))$.

Drzewo przeszukiwania ma co najwyżej $O(2^k)$ węzłów, więc pesymistyczny czas można ograniczyć przez $O(2^k g^2 alpha(g))$. Każdy poziom rekurencji przechowuje kopię planszy, co daje $O(g(k+1))$ pamięci pomocniczej wraz ze współdzieloną strukturą zbiorów rozłącznych. Praktyczne przyspieszenie wynika z eliminowania gałęzi przed ich rozwinięciem, a nie z usunięcia wykładniczej złożoności pesymistycznej.
