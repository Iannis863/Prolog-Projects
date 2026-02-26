sublist([_|T], Start, End, Sub) :-          %we drop the head
    Start > 1,                              %condition
    NewStart is Start - 1,                  %decrement start
    NewEnd is End - 1,                      %decrement end
    sublist(T, NewStart, NewEnd, Sub).      %recursion

sublist([H|T], 1, End, [H|Sub]) :-          %we take the head - if Start = 1
    End > 1,                                %condition
    NewEnd is End - 1,                      %decrement end
    sublist(T, 1, NewEnd, Sub).       %recursion

sublist([H|_], 1, 1, [H]).                  %base case - take only the head when Start = 1 and End = 1

/*
sublist([a,b,c,d,e], 2, 4, Sub). Sub = [b,c,d]      drop the head
sublist([b,c,d,e], 1, 3, Sub).   Sub = [b,c,d]      take the head
sublist([c,d,e], 1, 2, Sub).     Sub = [c,d]        take the head
sublist([d,e], 1, 1, Sub).       Sub = [d]          take the head
*/