instructions = Dict{String,Dict{String, Any}}()

open("input.txt", "r") do f
    for line in eachline(f)
        parts = split(line, " is ")
        if startswith(parts[2], "at")
            subparts = split(parts[2], " ")
            instructions[parts[1]] = Dict(
                "operation" => "value",
                "coords" => (
                    parse(Int, split(subparts[2], ",")[1]),
                    parse(Int, split(subparts[2], ",")[2])
                )
            )
        elseif startswith(parts[2], "between")
            subparts = split(parts[2], " ")
            instructions[parts[1]] = Dict(
                "operation" => "between",
                "nodes" => [subparts[2], subparts[4]]
            )
        else
            subparts = split(parts[2], " from ")
            instructions[parts[1]] = Dict(
                "operation" => "offset",
                "coords" => (
                    parse(Int, split(subparts[1], ",")[1]),
                    parse(Int, split(subparts[1], ",")[2])
                ),
                "nodes" => [subparts[2]]
            )
        end
    end
end


memo = Dict{String, Tuple{Int, Int}}()
function find_location(node_id)
    if !haskey(memo, node_id)
        if instructions[node_id]["operation"] == "value"
            memo[node_id] = instructions[node_id]["coords"]
        elseif instructions[node_id]["operation"] == "between"
            memo[node_id] = (find_location(instructions[node_id]["nodes"][1]) .+ find_location(instructions[node_id]["nodes"][2])) ./ 2
        else
            memo[node_id] = find_location(instructions[node_id]["nodes"][1]) .+ instructions[node_id]["coords"]
        end
    end
    return memo[node_id]
end

println(find_location("SHOVEL"))
