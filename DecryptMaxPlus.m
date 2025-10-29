function DecryptMaxPlus(K, C)
    n := number_of_columns(K)
    P := vector length n
    for j in 1..n:
        t := +infinity
        for i in 1..n:
            t := min(t, C[i] - K[i,j])
        P[j] := t
    return P
