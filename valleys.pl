% Find all valley numbers that can be formed from the unique digits of a given number N. Problem 4.

valley_numbers(N, Valleys) :-  %main predicate
    digits_unique(N, Digits),  %get unique digits
    subsets(Digits, Subsets),  %get subsets of length >= 3
    findall(Num,
        ( member(S, Subsets),  %is a subset
          perm(S, P),          %permutation of subset
          is_valley(P),        %check if it is a valley
          digits_to_number(P, Num)  %convert back to number
        ),
        Valleys).  

subsets(Digits, GoodSubsets) :-  %get subsets of length >= 3
    all_subsets(Digits, All),    %get all subsets
    subsets_len3(All, GoodSubsets).   %get only those of length >= 3

all_subsets([], [[]]).

all_subsets([H|T], Subsets) :-  %get all subsets recursively
    all_subsets(T, S1),
    add_head(H, S1, S2),
    append(S1, S2, Subsets).

add_head(_, [], []).

add_head(H, [S|Rest], [[H|S]|More]) :-  %add head to each subset
    add_head(H, Rest, More).

subsets_len3([], []).

subsets_len3([S|T], [S|R]) :-  %keep subset if length >= 3
    length(S, L), L >= 3, !,
    subsets_len3(T, R).

subsets_len3([_|T], R) :-      %skip subset if length < 3
    subsets_len3(T, R).

digits_unique(N, Digits) :-      %get unique digits of N
    digits_list(N, DigitsList),
    remove_duplicates(DigitsList, Digits).

digits_list(N, [N]) :-   %single digit number
    N < 10, !.

digits_list(N, Digits) :-   %get all digits of N
    D is N mod 10,
    N1 is N // 10,
    digits_list(N1, Ds1),
    append(Ds1, [D], Digits).

remove_duplicates([], []).

remove_duplicates([H|T], R) :-  %remove duplicates recursively, if H in T skip it
    member(H, T), !,
    remove_duplicates(T, R).

remove_duplicates([H|T], [H|R]) :- %keep H and continue
    remove_duplicates(T, R).

perm([], []).

perm(L, [H|T]) :-   %generate permutation by removing one element and permuting the rest
    remove_one(H, L, Rest),
    perm(Rest, T).

remove_one(X, [X|T], T).  %remove one occurrence of X from the list

remove_one(X, [H|T], [H|R]) :-   %keep head and try to remove one occurrence of X from the tail
    remove_one(X, T, R).

is_valley([A,B|R]) :-   %check if list of digits forms a valley, starting with a descent
    A > B,                   
    descend([A,B|R], 0).

descend([A,B|R], 0) :-   %continue descending if next digit is smaller
    A > B, !,
    descend([B|R], 0).

descend([A,B|R], 0) :-   %switch to ascending if next digit is larger
    A < B, !,                
    ascend([B|R]).

ascend([A,B|R]) :-  %continue ascending if next digit is larger
    A < B, !,
    ascend([B|R]).
    
ascend([_]).


digits_to_number(Digits, Num) :-  %convert list of digits back to number
    digits_to_number(Digits, 0, Num).

digits_to_number([], Accumulator, Accumulator).

digits_to_number([D|T], Accumulator, Num) :-  %build number recursively
    Accumulator1 is Accumulator * 10 + D,
    digits_to_number(T, Accumulator1, Num).