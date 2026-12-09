#import "common.typ": *
#show: notes.with(7, "Zależności przestrzenne jako układ równań liniowych")
= Od instrukcji do równań
Każdemu nazwanemu punktowi $P_i$ przypisujemy niewiadomy wektor z $RR^2$. Instrukcje określają położenie bezwzględne, przesunięcie względem innego punktu lub środek odcinka. Dla danego wektora $V$ otrzymujemy odpowiednio
$ P_i=V, quad P_i-P_j=V, quad 2P_i-P_j-P_k=0. $
Wszystkie równania są liniowe względem niewiadomych położeń. Jeżeli punkt występuje w równaniu wielokrotnie, jego współczynniki należy zsumować.

Dla $n$ punktów i $m$ instrukcji tworzymy macierz współczynników $A in RR^(m times n)$ oraz macierz prawych stron $B in RR^(m times 2)$. Macierz niewiadomych $X in RR^(n times 2)$ zawiera po jednym wierszu na punkt. Otrzymujemy
$ A X=B. $
Obie współrzędne mają tę samą macierz współczynników, więc wystarczy zredukować jedną macierz rozszerzoną $[A | B]$.
= Eliminacja
Metoda Gaussa–Jordana polega na wykonywaniu elementarnych operacji na wierszach macierzy rozszerzonej. Zamiana wierszy, mnożenie wiersza przez niezerowy skalar i dodawanie wielokrotności jednego wiersza do drugiego zachowują zbiór rozwiązań. Implementacja wybiera element główny o największej wartości bezwzględnej spośród dostępnych wierszy danej kolumny, normalizuje jego wiersz i zeruje pozostałe elementy kolumny.

Częściowy wybór elementu głównego poprawia stabilność numeryczną, jednak arytmetyka zmiennoprzecinkowa nie jest dokładna, a rozpoznawanie zera wymaga przyjęcia tolerancji.
= Jednoznaczność przy niepełnym rzędzie
Nie musimy wyznaczać wszystkich punktów, lecz jedynie SHOVEL i X. Załóżmy, że układ jest niesprzeczny. W zredukowanej postaci schodkowej równanie zmiennej bazowej ma postać
$ P_i + sum_(j in F) c_(i j) P_j = V_i, $
gdzie $F$ jest zbiorem indeksów zmiennych swobodnych.
#proposition("Jednoznaczność położenia")[Położenie jest jednoznacznie wyznaczone wtedy i tylko wtedy, gdy jego kolumna jest kolumną bazową, a wszystkie współczynniki zmiennych swobodnych w odpowiadającym jej wierszu są zerowe.]
#proof[W niesprzecznym układzie zmienne swobodne można wybierać dowolnie. Jeżeli którykolwiek ich współczynnik w równaniu zmiennej bazowej jest niezerowy, zmiana tej zmiennej swobodnej przy ustalonych pozostałych zmienia wartość zmiennej bazowej. Jeżeli wszystkie współczynniki są zerowe, pozostaje równanie $P_i=V_i$, niezależne od zmiennych swobodnych.]
Niepełny rząd macierzy nie wyklucza zatem wyznaczenia poszukiwanych punktów.
= Złożoność
Dla rzędu $r$ macierzy $A$ eliminacja na macierzy gęstej wymaga $O(m n r)$ operacji arytmetycznych, czyli co najwyżej $O(m n min(m,n))$. Macierz rozszerzona zajmuje $O(m(n+2))$ pamięci. Nie uwzględniamy kosztu parsowania ani przypisywania nazw do kolumn. Dowód jednoznaczności zakłada arytmetykę dokładną, którą implementacja jedynie przybliża.
