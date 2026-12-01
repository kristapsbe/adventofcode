counts = Dict{Int, Int}()

open("input.txt", "r") do f
    for line in eachline(f)
        int_line = parse(Int, line)
        if !haskey(counts, int_line)
            counts[int_line] = 0
        end
        counts[int_line] += 1
    end
end

n = 3
keys_sorted = collect(keys(counts))
idx = partialsortperm(keys_sorted, 1:n; by = k -> counts[k], rev = true)
top_keys = keys_sorted[idx]

println(prod(top_keys))

idx = partialsortperm(keys_sorted, 1:n; by = k -> counts[k], rev = false)
bottom_keys = keys_sorted[idx]

println(prod(bottom_keys))
