tree_pos = Vector{Vector{Int}}()

open("input.txt", "r") do f
    for (i, line) in enumerate(eachline(f))
        tmp_treeline = Vector{Int}()
        for (j, c) in enumerate(line)
            if c == '#'
                push!(tmp_treeline, j)
            end
        end
        push!(tree_pos, tmp_treeline)
    end
end

sq_ct = 0
for tl in 1:length(tree_pos)-1
    if length(tree_pos[tl]) > 1
        for ta in 1:length(tree_pos[tl])-1
            for tb in ta+1:length(tree_pos[tl])
                fp = tree_pos[tl][ta]
                sp = tree_pos[tl][tb]
                side_dist = sp-fp
                if checkbounds(Bool, tree_pos, tl+side_dist) && fp in tree_pos[tl+side_dist] && sp in tree_pos[tl+side_dist]
                    global sq_ct += 1
                end
            end
        end
    end
end

println(sq_ct)
