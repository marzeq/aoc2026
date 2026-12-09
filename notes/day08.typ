#import "common.typ": *
#show: notes.with(8, "Indeksowanie rekurencyjnie konstruowanego napisu")
= Wzrost długości napisu
Niech $S_0$ będzie napisem początkowym długości $l$. W kroku $n>=1$ dopisujemy odwrócony fragment długości $n$, rozpoczynający się na indeksie $n-1$ poprzedniego napisu. Przy indeksowaniu od zera i przedziałach prawostronnie otwartych mamy
$ S_n=S_(n-1) + "rev"("substring"(S_(n-1), n-1, 2n-1)). $
Znak plus oznacza konkatenację. Zakładamy, że wszystkie pobierane fragmenty istnieją.

Długość napisu po kroku $n$ wynosi
$ L_n=l+T_n, quad T_n=n(n+1)/2. $
Przechowywanie całego napisu wymaga pamięci proporcjonalnej do jego długości, co jest niepraktyczne dla dużych indeksów. Zamiast tego wyznaczamy pojedyncze znaki, cofając się po indeksach.
= Wyznaczanie bloku
Dla indeksu bezwzględnego $i>=l$ niech $j=i-l$. Znak należy do jedynego bloku dopisanego w kroku $n$ spełniającym
$ T_(n-1)<=j<T_n. $
Równoważnie, $n$ jest najmniejszą dodatnią liczbą całkowitą, dla której $T_n>j$. Liczby trójkątne są ściśle rosnące, więc możemy zastosować wyszukiwanie wykładnicze w celu ustalenia górnej granicy, a następnie wyszukiwanie binarne. Nie musimy konstruować napisu ani obliczać pierwiastków zmiennoprzecinkowych.

Przesunięcie wewnątrz bloku wynosi $k=j-T_(n-1)$, gdzie $0<=k<n$.
= Odwrócenie przekształcenia indeksu
Dopisany blok jest odwróceniem fragmentu rozpoczynającego się na indeksie $n-1$. Przesunięciu $k$ odpowiada więc przesunięcie $n-1-k$ w pierwotnym fragmencie. Pierwotny indeks bezwzględny wynosi
$ i'= (n-1)+(n-1-k)=2n-2-k. $
Z konstrukcji wynika $S[i]=S[i']$, gdzie $S$ oznacza docelowy napis.
#proposition("Zakończenie i poprawność")[Wielokrotne stosowanie tego przekształcenia aż do uzyskania indeksu w napisie początkowym pozwala odczytać szukany znak.]
#proof[Każde przekształcenie wskazuje identyczny znak w poprzednim napisie. Kopiowany fragment w całości należy do tego napisu, zatem $i'<L_(n-1)<=i$. Nieujemny indeks ściśle maleje, więc proces musi się zakończyć. Równość znaków na każdym etapie dowodzi poprawności wyniku.]
= Złożoność
Wyznaczenie bloku zajmuje $O(log(i+2))$ czasu. Nowy indeks jest nie większy niż $2n-2=O(sqrt(i))$, ponieważ $T_(n-1)<=i-l$. Dla dostatecznie dużych indeksów daje to $O(log log(i+2))$ przekształceń do osiągnięcia ograniczonego indeksu. Koszty kolejnych wyszukiwań maleją asymptotycznie geometrycznie, więc łączny czas na znak wynosi $O(log(i+2))$, a pamięć pomocnicza jest stała. Dla wyniku długości $q$ rozpoczynającego się na indeksie $a$ otrzymujemy $O(q log(a+q+2))$ czasu i $O(q)$ pamięci na wynik, poza napisem początkowym.

Implementacja dzieli parzysty czynnik iloczynu $n(n+1)$ przez dwa przed mnożeniem, ograniczając ryzyko przepełnienia pośredniego. Nie gwarantuje to bezpieczeństwa dla dowolnych danych: liczby trójkątne i granice wyszukiwania nadal muszą mieścić się w typie całkowitym.
