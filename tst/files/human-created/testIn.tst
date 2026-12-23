#
gap> START_TEST("testIn.tst");

#
gap> TestIn := function(G, n)
>     local i, g;
>     for i in [1..n] do
>         g := PseudoRandom(G);
>         if not g in G then
>             return false;
>         fi;
>     od;
>     return true;
> end;;

#
gap> TestInParentWreathProduct := function(G, n)
>     local comp, K, H, P, i, g, h;
>     comp := ComponentsOfWreathProduct(G);
>     K := comp[1];
>     H := comp[2];
>     if IsPermGroup(G) and IsBound(WreathProductInfo(G).productType) then
>         P := WreathProductProductAction(K, SymmetricGroup(MovedPoints(H)));
>     else
>         P := WreathProduct(K, SymmetricGroup(MovedPoints(H)));
>     fi;
>     for i in [1..n] do
>         g := PseudoRandom(P);
>         if not g in P then
>             return false;
>         fi;
>         h := ImageElm(Projection(P), g);
>         if not h in H and g in G then
>             return false;
>         fi;
>         if h in H and not g in G then
>             return false;
>         fi;
>     od;
>     return true;
> end;;

#
gap> TestInParent := function(G, n)
>     local W, P, i, g, h;
>     W := Group(GeneratorsOfGroup(G));
>     if IsPermGroup(G) then
>         P := SymmetricGroup(MovedPoints(G));
>     elif IsMatrixGroup(G) then
>         P := GL(DimensionOfMatrixGroup(G), FieldOfMatrixGroup(G));
>     else
>         return Error("Test not implemented for this representation!");
>     fi;
>     for i in [1..n] do
>         g := PseudoRandom(P);
>         if g in W and not g in G then
>             return false;
>         fi;
>         if not g in W and g in G then
>             return false;
>         fi;
>     od;
>     return true;
> end;;

# S_10 wr (S_5 x S_5)
gap> K := SymmetricGroup(10);;
gap> H := DirectProduct([SymmetricGroup(5), SymmetricGroup(5)]);;
gap> G := WreathProduct(K, H);;
gap> TestIn(G, 20);
true
gap> TestInParentWreathProduct(G, 20);
true
gap> TestInParent(G, 20);
true

# A_8 wr D_12
gap> K := AlternatingGroup(8);;
gap> H := DihedralGroup(IsPermGroup, 12);;
gap> G := WreathProduct(K, H);;
gap> TestIn(G, 20);
true
gap> TestInParentWreathProduct(G, 20);
true
gap> TestInParent(G, 20);
true

# A_8 wr D_6
gap> K := AlternatingGroup(8);;
gap> H := DihedralGroup(IsPermGroup, 6);;
gap> G := WreathProductProductAction(K, H);;
gap> TestIn(G, 20);
true
gap> TestInParentWreathProduct(G, 20);
true
gap> TestInParent(G, 20);
true

# Sp(8, 9) wr A_7
gap> K := SP(8, 9);;
gap> H := AlternatingGroup(7);;
gap> G := WreathProduct(K, H);;
gap> TestIn(G, 20);
true
gap> TestInParentWreathProduct(G, 20);
true

# Permutations moving points outside the domain of G
gap> G := WreathProduct(SymmetricGroup(5), SymmetricGroup(6));;
gap> (1,100) in G;
false
gap> G := WreathProductProductAction(SymmetricGroup(3), SymmetricGroup(2));;
gap> (9,10) in G;
false

# Matrices of the wrong dimension
gap> G := WreathProduct(GL(2,3), SymmetricGroup(3));;
gap> IdentityMat(4, GF(3)) in G;
false
gap> IdentityMat(8, GF(3)) in G;
false

# K or H not acting on an initial segment of the positive integers
gap> G := WreathProduct(Group((2,3)), SymmetricGroup(3));;
gap> TestIn(G, 20);
true
gap> (2,3) in G;
false
gap> G := WreathProduct(SymmetricGroup(3), Group((2,3)));;
gap> TestIn(G, 20);
true
gap> (1,4) in G;
false

# Product action, permutations that agree with elements of G on many points
gap> G := WreathProductProductAction(SymmetricGroup(3), SymmetricGroup(2));;
gap> ForAny(Combinations([1..9], 2), p -> (p[1],p[2]) in G);
false
gap> G := WreathProductProductAction(SymmetricGroup(3), Group((1,2,3)));;
gap> ForAny(Combinations([1..27], 2), p -> (p[1],p[2]) in G);
false

# Wreath product constructed from a homomorphism
gap> H := Group((1,2,3,4), (1,3));;
gap> hom := ActionHomomorphism(H, [[1,3], [2,4]], OnSets, "surjective");;
gap> G := WreathProduct(SymmetricGroup(3), H, hom);;
gap> TestIn(G, 20);
true
gap> (1,4) in G;
false
gap> G := WreathProductProductAction(SymmetricGroup(3), hom);;
gap> TestIn(G, 20);
true
gap> (2,3) in G;
false

#
gap> STOP_TEST("testIn.tst");
