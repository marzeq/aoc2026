#import "common.typ": *
#show: notes.with(3, "Zliczanie kwadratów")
= Model geometryczny
Niech $T subset.eq ZZ^2$ będzie zbiorem pozycji drzew na planszy o szerokości $w$ i wysokości $h$. Współrzędne rosną w prawo i w dół. Szukamy kwadratów o wszystkich wierzchołkach należących do $T$, najpierw równoległych do osi, a następnie dowolnie obróconych.

Sprawdzenie wszystkich czwórek drzew wymaga $O(|T|^4)$ prób. Zamiast tego wystarczy wybrać wierzchołek $P=(x,y)$ i wektor boku $v=(a,b)$. Niech
$ R(v)=(-b,a). $
Wektory $v$ i $R(v)$ mają tę samą długość, a ich iloczyn skalarny wynosi zero. Zatem punkty
$ P, quad P+v, quad P+R(v), quad P+v+R(v) $
są wierzchołkami kwadratu, o ile $v != 0$.
= Reprezentacja kanoniczna
#proposition("Jednoznaczność")[Każdy kwadrat ma dokładnie jedną powyższą reprezentację spełniającą $a>0$ oraz $b>=0$.]
#proof[W przypadku kwadratu obróconego wybieramy jego najwyższy wierzchołek. Oba wychodzące z niego boki skierowane są w dół, jeden w prawo, drugi w lewo. Wybieramy bok skierowany w prawo jako $v$; drugi jest jego obrotem o kąt prosty. Dla kwadratu równoległego do osi wybieramy lewy górny wierzchołek i poziomy bok skierowany w prawo. Odwrotnie, warunki na $a$ i $b$ wymuszają właśnie taki wybór wierzchołka i boku.]
= Ograniczenia i zliczanie
Pozostałe wierzchołki mają współrzędne
$ (x+a,y+b), quad (x-b,y+a), quad (x+a-b,y+a+b). $
Wszystkie leżą na planszy wtedy i tylko wtedy, gdy
$ 1 <= a < min(w-x,h-y), $
$ 0 <= b < min(x+1,h-y-a). $
Wynika to z ograniczeń na skrajne współrzędne. Dla każdego drzewa sprawdzamy wektory z tych zakresów i obecność drzew w pozostałych trzech wierzchołkach. Dzięki jednoznaczności nie musimy usuwać duplikatów. Przypadek $b=0$ zaliczamy do części pierwszej, a każdy znaleziony kwadrat do części drugiej.
= Złożoność
Dla planszy $n$ na $n$ zawierającej $t$ drzew czas wynosi $O(n^2+t n^2)$ przy sprawdzaniu obecności drzewa w czasie stałym. Alternatywnie można rozpatrywać pary drzew jako końce boku, uzyskując $O(n^2+t^2)$, co może być korzystniejsze dla rzadko zapełnionych plansz. Implementacja stosuje pierwszą metodę.
