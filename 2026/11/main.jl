instructions = Vector{Vector{Vector{String}}}()
open("input.txt", "r") do f
    for line in eachline(f)
        i_part = split(split(line, " = ")[2], " if ")
        push!(instructions, [split(i, " ") for i in i_part])
    end
end

p1 = 2026
for i in instructions
    if length(i) > 1
        if i[2][2] == "<"
            if parse(Int, replace(i[2][1], "acc" => p1)) >= parse(Int, replace(i[2][3], "acc" => p1))
                continue
            end
        else
            if parse(Int, replace(i[2][1], "acc" => p1)) <= parse(Int, replace(i[2][3], "acc" => p1))
                continue
            end
        end
    end

    if i[1][2] == "+"
        global p1 = parse(Int, replace(i[1][1], "acc" => p1)) + parse(Int, replace(i[1][3], "acc" => p1))
    else
        global p1 = parse(Int, replace(i[1][1], "acc" => p1)) - parse(Int, replace(i[1][3], "acc" => p1))
    end
end

println(p1)
