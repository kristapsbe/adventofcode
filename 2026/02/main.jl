dist_map = Dict('r'=>0, 'o'=>1, 'y'=>2, 'g'=>3, 'b'=>4, 'v'=>5)
counts = Dict{Char, Int}()

s = strip(read("input.txt", String))

tot_dist = 0
curr_c = dist_map['r']
counts['r'] = 1

for c in s
    global curr_c

    counts[c] = get(counts, c, 0) + 1
    next_c = dist_map[c]
    tmp_dist = next_c - curr_c
    if tmp_dist > 0
        global tot_dist += tmp_dist
    else
        global tot_dist += tmp_dist + 6
    end
    curr_c = next_c
end

println(tot_dist)

tot_dist = 0

for (k, v) in counts
    global tot_dist += (v - 1) * 6
end


curr_c = 6

for c in first.(sort(filter(p -> p.first != 'r', collect(dist_map)), by = last, rev = true))
    if haskey(counts, c)
        global curr_c
        next_c = dist_map[c]
        global tot_dist += (next_c - curr_c) + 6
        curr_c = next_c
    end
end

println(tot_dist)
