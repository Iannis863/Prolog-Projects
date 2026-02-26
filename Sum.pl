all_consecutive_sums(N, Seqs) :-
    N > 0,                               % N must be a positive number
    max_len(N, max, Kmax),               % compute max terms in sum possible
    findall(Seq,                       
            (
                between(2, Kmax, K),     % try K = 1..Kmax
                find_start(N, K, A),     % compute start of sequence
                A >= 1,                  % start >= 1
                End is A + K - 1,        % end of sequence
                numlist(A, End, Seq)     % build the list [A, A+1, ..., End]
            ),
            Seqs).


max_len(N, max, Kmax) :-          % Kmax = floor((sqrt(8N + 1) - 1) / 2)
    Tmp is sqrt(8*N + 1),
    Kmax is floor((Tmp - 1) / 2).


find_start(N, K, A) :-            % A = (N - (0 + 1 + ... + (K-1))) / K
    SumPrefix is K*(K-1)//2,      
    Numerator is N - SumPrefix,  
    Numerator > 0,                
    0 =:= Numerator mod K,        
    A is Numerator // K.          

/*
Example usage:
?- all_consecutive_sums(15, Seqs).
Kmax = 5
between(2, 5, K)
K = 2 -> A = 7 -> Seq = [7, 8]
K = 3 -> A = 4 -> Seq = [4, 5, 6]
K = 4 -> A = 2.25 (not valid)
K = 5 -> A = 1 -> Seq = [1, 2, 3, 4, 5]
Seqs = [[7, 8], [4, 5, 6], [1, 2, 3, 4, 5]].
*/