p1_connections = Dict{String,Set{String}}()

open("input.txt", "r") do f
    for line in eachline(f)
        parts = split(line, '-')
        if !haskey(p1_connections, parts[1])
            p1_connections[parts[1]] = Set{String}()
        end
        new_connections = Set{String}(split(parts[2], ','))
        p1_connections[parts[1]] = union(p1_connections[parts[1]], new_connections)
        for nc in new_connections
            if !haskey(p1_connections, nc)
                p1_connections[nc] = Set{String}()
            end
            push!(p1_connections[nc], parts[1])
        end
    end
end

while length(keys(p1_connections)) > 1
    min_len = minimum(map(x -> length(x), values(p1_connections)))
    remove_keys = keys(filter(pair -> length(pair.second) == min_len, p1_connections))
    tmp_connections = Dict{String,Set{String}}()
    for (key, value) in p1_connections
        if !in(key, remove_keys)
            tmp_connections[key] = filter(v -> !in(v, remove_keys), value)
        end
    end

    global p1_connections = tmp_connections
end

println(p1_connections)
