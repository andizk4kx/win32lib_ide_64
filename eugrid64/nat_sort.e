-- nat_sort.e
-- Ersatz fuer natsort.e von Andy Serpa (liegt EuGrid nicht bei), damit
-- style.exw laeuft. Vergleicht Texte so, dass "a2" vor "a10" kommt.

function nat_parts(sequence s)
    sequence r
    integer i
    atom n
    r = {}
    i = 1
    while i <= length(s) do
        if atom(s[i]) and s[i] >= '0' and s[i] <= '9' then
            n = 0
            while i <= length(s) do
                if sequence(s[i]) then exit end if
                if s[i] < '0' or s[i] > '9' then exit end if
                n = n * 10 + s[i] - '0'
                i += 1
            end while
            r = append(r, {0, n})
        else
            if atom(s[i]) and s[i] >= 'A' and s[i] <= 'Z' then
                r = append(r, {1, s[i] + 32})
            else
                r = append(r, {1, s[i]})
            end if
            i += 1
        end if
    end while
    return r
end function

global function nat_compare(object a, object b)
    integer c
    if sequence(a) and sequence(b) then
        c = compare(nat_parts(a), nat_parts(b))
        if c then return c end if
    end if
    return compare(a, b)
end function
