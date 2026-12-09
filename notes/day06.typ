#import "common.typ": *
#show: notes.with(6, "Odtwarzanie współrzędnych siatki kwadratowej")
= Odtwarzanie współrzędnych z odległości
Dane opisują graf sąsiedztwa pełnej siatki kwadratowej o jednostkowych krawędziach i długości boku $s$ (po $s+1$ wierzchołków na każdym boku). Wierzchołki mają dowolne identyfikatory.

Wybieramy narożnik $A$ na podstawie stopnia równego dwa. Spośród pozostałych narożników wybieramy najbliższy, $B$. Sąsiednie narożniki są odległe o $s$, a przeciwległy o $2s$. Bez straty ogólności przyjmujemy $A=(0,0)$ i $B=(s,0)$.

Dla dowolnego wierzchołka $P=(x,y)$ wyznaczamy odległości $d_A$ i $d_B$ za pomocą przeszukiwania wszerz (BFS). W pełnej siatce odległość grafowa jest równa odległości Manhattan: każda krawędź zmienia jedną współrzędną o jeden, a ścieżka monotoniczna osiąga wynikające stąd dolne ograniczenie. Zatem
$ d_A=x+y, quad d_B=s-x+y. $
Dodając i odejmując równania, otrzymujemy
$ x=(d_A-d_B+s)/2, quad y=(d_A+d_B-s)/2. $
Wystarczą więc dwa przeszukiwania grafu. Dla poprawnej siatki dzielenia są dokładne.
= Środek
Środek ma współrzędne $(s/2,s/2)$ i jest niezmienniczy względem symetrii kwadratu. Aby uniknąć ułamków, sprawdzamy $2x=s$ oraz $2y=s$. W części pierwszej nie potrzebujemy zatem orientacji bezwzględnej.
= Orientacja bezwzględna
Odtworzone współrzędne są określone z dokładnością do symetrii kwadratu i przesunięcia. Definiujemy
$ R(x,y)=(-y,x), quad M(x,y)=(-x,y). $
Osiem orientacji liniowych ma postać $R^k M^e$, gdzie $k in {0,1,2,3}$ oraz $e in {0,1}$. Wyczerpują one wszystkie wybory obrazu pierwszej osi i dwóch prostopadłych kierunków drugiej osi.

Dla każdej orientacji $Q$ oznaczmy odtworzoną pozycję lampki $i$ przez $p_i$. Znana pozycja $q_1=(47,30)$ jednoznacznie wyznacza przesunięcie:
$ t=q_1-Q p_1. $
Sprawdzamy następnie $Q p_i+t=q_i$ dla pozostałych punktów odniesienia: $q_2=(29,59)$ i $q_3=(56,35)$. Szukana pozycja wynosi $Q p_(2026)+t$ dla zaakceptowanej orientacji.

Trzy podane punkty nie są współliniowe, więc dwa przekształcenia afiniczne zgodne na tych punktach muszą być identyczne. Istnienie rozwiązania wynika z założeń zadania.
= Złożoność
Dla $v$ wierzchołków i $e$ krawędzi dwa przeszukiwania wszerz oraz odtworzenie współrzędnych wymagają $O(v+e)$ czasu i pamięci wraz z grafem. W siatce $e=O(v)$, więc złożoność jest liniowa względem liczby wierzchołków. Sprawdzenie ośmiu orientacji zajmuje czas stały po uzyskaniu współrzędnych punktów odniesienia.
