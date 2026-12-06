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

p2_connections = deepcopy(p1_connections)
p2_nodes = nothing

while length(keys(p1_connections)) > 1
    min_len = minimum(map(x -> length(x), values(p1_connections)))
    remove_keys = collect(keys(filter(pair -> length(pair.second) == min_len, p1_connections)))
    if isnothing(p2_nodes)
        # picking out an arbitrary corner for p2 to start with
        global p2_nodes = Dict{String, Tuple{Int, Int}}(remove_keys[1] => (1, 1))
    end
    tmp_connections = Dict{String,Set{String}}()
    for (key, value) in p1_connections
        if !in(key, remove_keys)
            tmp_connections[key] = filter(v -> !in(v, remove_keys), value)
        end
    end

    global p1_connections = tmp_connections
end

println(p1_connections)

tmp_n = collect(p2_connections[collect(keys(p2_nodes))[1]])
p2_nodes[tmp_n[1]] = (1, 2)
p2_nodes[tmp_n[2]] = (2, 1)

p2_todo = Set{String}(tmp_n)

while length(p2_todo) > 0
    tmp_todo = Set{String}()

    for cn in p2_todo
        traversed = Set{String}(collect(keys(p2_nodes)))
        checkable = setdiff(p2_connections[cn], traversed)
        union!(tmp_todo, checkable)

        for c in checkable
            have_coords = collect(intersect(p2_connections[c], traversed))
            if length(have_coords) == 1
                if p2_nodes[have_coords[1]][1] > p2_nodes[have_coords[1]][2]
                    p2_nodes[c] = (p2_nodes[have_coords[1]][1]+1, p2_nodes[have_coords[1]][2])
                else
                    p2_nodes[c] = (p2_nodes[have_coords[1]][1], p2_nodes[have_coords[1]][2]+1)
                end
            else
                p2_nodes[c] = (
                    max(p2_nodes[have_coords[1]][1], p2_nodes[have_coords[2]][1]),
                    max(p2_nodes[have_coords[1]][2], p2_nodes[have_coords[2]][2])
                )
            end
        end
    end

    global p2_todo = tmp_todo
end

# The light with ID 1 goes at coordinates 47,30.
# The light with ID 2 goes at coordinates 29,59.
# The light with ID 3 goes at coordinates 56,35.
#
# 1 to 2 should be (-18, 29)
# 1 to 3 should be (9, 5)
# solved it by hand
# TODO: implement a general solution at some point
println(p2_nodes["2"][2]-p2_nodes["1"][2], " | ", p2_nodes["1"][1]-p2_nodes["2"][1])
println(p2_nodes["3"][2]-p2_nodes["1"][2], " | ", p2_nodes["1"][1]-p2_nodes["3"][1])
println(47+(p2_nodes["2026"][2]-p2_nodes["1"][2]), " | ", 30+(p2_nodes["1"][1]-p2_nodes["2026"][1]))
