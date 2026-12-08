instructions = Dict{String, Vector{Dict{String, Any}}}()
open("input.txt", "r") do f
    for line in eachline(f)
        parts = split(line, " is ")
        if !haskey(instructions, parts[1])
            instructions[parts[1]] = Vector{Dict{String, Any}}()
        end

        if startswith(parts[2], "at")
            subparts = split(parts[2], " ")
            push!(
                instructions[parts[1]],
                Dict(
                    "operation" => "value",
                    "coords" => (
                        parse(Int, split(subparts[2], ",")[1]),
                        parse(Int, split(subparts[2], ",")[2])
                    )
                )
            )
        elseif startswith(parts[2], "between")
            subparts = split(parts[2], " ")
            push!(
                instructions[parts[1]],
                Dict(
                    "operation" => "between",
                    "nodes" => [subparts[2], subparts[4]]
                )
            )

#             if !haskey(instructions, subparts[2])
#                 instructions[subparts[2]] = Vector{Dict{String, Any}}()
#             end
#             push!(
#                 instructions[subparts[2]],
#                 Dict(
#                     "operation" => "mirrors",
#                     "nodes" => [subparts[4], parts[1]]
#                 )
#             )
#
#             if !haskey(instructions, subparts[4])
#                 instructions[subparts[4]] = Vector{Dict{String, Any}}()
#             end
#             push!(
#                 instructions[subparts[4]],
#                 Dict(
#                     "operation" => "mirrors",
#                     "nodes" => [subparts[2], parts[1]]
#                 )
#             )
        else
            subparts = split(parts[2], " from ")
            push!(
                instructions[parts[1]],
                Dict(
                    "operation" => "offset",
                    "coords" => (
                        parse(Int, split(subparts[1], ",")[1]),
                        parse(Int, split(subparts[1], ",")[2])
                    ),
                    "nodes" => [subparts[2]]
                )
            )

            if !haskey(instructions, subparts[2])
                instructions[subparts[2]] = Vector{Dict{String, Any}}()
            end
            push!(
                instructions[subparts[2]],
                Dict(
                    "operation" => "offset",
                    "coords" => (
                        -parse(Int, split(subparts[1], ",")[1]),
                        -parse(Int, split(subparts[1], ",")[2])
                    ),
                    "nodes" => [parts[1]]
                )
            )
        end
    end
end

memo = Dict{String, Tuple{Int, Int}}()
function find_location(node_id, traversed_path)
    if !in(node_id, traversed_path)
        expanded_path = union(traversed_path, [node_id])
        if !haskey(memo, node_id) && haskey(instructions, node_id)
            for i in instructions[node_id]
                if i["operation"] == "value"
                    memo[node_id] = i["coords"]
                elseif i["operation"] == "between"
                    if find_location(i["nodes"][1], expanded_path) &&
                        find_location(i["nodes"][2], expanded_path) &&
                        haskey(memo, i["nodes"][1]) &&
                        haskey(memo, i["nodes"][2])
                        memo[node_id] = (memo[i["nodes"][1]] .+ memo[i["nodes"][2]]) ./ 2
                    end
                else
                    if find_location(i["nodes"][1], expanded_path) && haskey(memo, i["nodes"][1])
                        memo[node_id] = memo[i["nodes"][1]] .+ i["coords"]
                    end
                end
            end
        end
        return true
    end
    return false
end

find_location("SHOVEL", Set{String}())
println(memo["SHOVEL"])
# TODO: looks like this has to be solved as a system of euqations
# (+ it potentially requires characteristics to be transferred via parallel lines)
# deal with this later
# find_location("X", Set{String}())
# println(memo["X"])
