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

sq_ct = 0
for tl in 1:length(tree_pos)-1
    if length(tree_pos[tl]) > 0
        for ta in tree_pos[tl]
            for viable_tb in 0:(ta-1)
                if checkbounds(Bool, tree_pos, tl+viable_tb)
                    curr_check = tree_pos[tl+viable_tb]
                    for tb in curr_check[(curr_check .> ta)]
                        if checkbounds(Bool, tree_pos, tl+viable_tb+(tb-ta)) && tb-viable_tb in tree_pos[tl+viable_tb+(tb-ta)] && checkbounds(Bool, tree_pos, tl+(tb-ta)) && ta-viable_tb in tree_pos[tl+(tb-ta)]
                            global sq_ct += 1
                        end
                    end
                end
            end
        end
    end
end

println(sq_ct)
