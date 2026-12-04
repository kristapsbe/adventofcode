barcodes = Vector{String}()

open("input.txt", "r") do f
    for line in eachline(f)
        push!(barcodes, line)
    end
end

pt1 = 0

for b in barcodes
    for i in 1:length(b)
        is_valid = true
        for j in 1:i
            rep = unique(b[j:i:end])
            is_valid = length(rep) == 1 || (length(rep) == 2) && '?' in rep
            if !is_valid
                break
            end
        end
        if is_valid
            global pt1 += i
            break
        end
    end
end

println(pt1)

pt2 = 0

b = join(barcodes)
for i in 1:length(b)
    is_valid = true
    for j in 1:i
        rep = unique(b[j:i:end])
        is_valid = length(rep) == 1 || (length(rep) == 2) && '?' in rep
        if !is_valid
            break
        end
    end
    if is_valid
        global pt2 += i
        break
    end
end

println(pt2)
