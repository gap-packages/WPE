#
gap> START_TEST("testFallback.tst");

# Compare with the same group without the information that it is a wreath product
gap> TestFallback := function(G)
>     local U, elms, x, y, z;
>     U := Group(GeneratorsOfGroup(G));
>     if Length(ConjugacyClasses(G)) <> Length(ConjugacyClasses(U)) then
>         return false;
>     fi;
>     if Sum(ConjugacyClasses(G), Size) <> Size(U) then
>         return false;
>     fi;
>     elms := List(ConjugacyClasses(U), Representative);
>     for x in elms do
>         if Centraliser(G, x) <> Centraliser(U, x) then
>             return false;
>         fi;
>         y := x ^ PseudoRandom(U);
>         z := RepresentativeAction(G, x, y);
>         if z = fail or not z in U or x ^ z <> y then
>             return false;
>         fi;
>     od;
>     return ForAll([2 .. Length(elms)],
>                   i -> RepresentativeAction(G, elms[i - 1], elms[i]) = fail);
> end;;

# Product action
gap> K := SymmetricGroup(3);;
gap> TestFallback(WreathProductProductAction(K, SymmetricGroup(2)));
true
gap> TestFallback(WreathProductProductAction(K, SymmetricGroup(3)));
true
gap> TestFallback(WreathProductProductAction(K, Group((1,2,3))));
true

# K or H not acting on an initial segment of the positive integers
gap> TestFallback(WreathProduct(Group((2,3)), SymmetricGroup(3)));
true
gap> TestFallback(WreathProduct(K, Group((2,3))));
true
gap> TestFallback(WreathProduct(K, SymmetricGroup([2,3,4])));
true

# Wreath product constructed from a homomorphism
gap> H := Group((1,2,3,4), (1,3));;
gap> hom := ActionHomomorphism(H, [[1,3], [2,4]], OnSets, "surjective");;
gap> TestFallback(WreathProduct(K, H, hom));
true
gap> IsomorphismWreathProduct(WreathProduct(K, H, hom));
Error, the representation of the wreath product <G> is not supported

#
gap> STOP_TEST("testFallback.tst");
