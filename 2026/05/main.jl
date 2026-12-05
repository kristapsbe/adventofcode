seen_numbers = Set{Int}()

function press_buttons_p1(curr_val, d)
    if curr_val != "" && !in(curr_val, seen_numbers) && length(curr_val) < 5
        curr_val_i = parse(Int, curr_val)
        push!(seen_numbers, curr_val_i)
        if d > 0
            for n in [
                [curr_val*a for a in ["1", "7"]]; # [A]
                [string(curr_val_i*a) for a in [5, 6]]; # [*A]
                [string(div(curr_val_i, a)) for a in [3]]; # [/A]
                [replace(curr_val, "0" => "8"), replace(curr_val, "1" => "9")]; # [A->B]
                [string(curr_val_i, base=8), chop(curr_val)] # [oct] and [bksp]
            ]
                if n != ""
                    press_buttons_p1(string(parse(Int, n)), d-1)
                end
            end
        end
    end
end

press_buttons_p1("0", 3)

println(sum(seen_numbers))

seen_numbers = Set{Int}()
to_process = [0]

while length(to_process) > 0
    tmp_to_process = Vector{Int}()
    for curr_val in to_process
        curr_val_s = string(curr_val)
        for n in [
            [curr_val_s*a for a in ["1", "7"]]; # [A]
            [string(curr_val*a) for a in [5, 6]]; # [*A]
            [string(div(curr_val, a)) for a in [3]]; # [/A]
            [replace(curr_val_s, "0" => "8"), replace(curr_val_s, "1" => "9")]; # [A->B]
            [string(curr_val, base=8), chop(curr_val_s)] # [oct] and [bksp]
        ]
            if n != "" && length(n) < 5
                curr_n = parse(Int, n)
                if !in(curr_n, seen_numbers)
                    push!(seen_numbers, curr_n)
                    push!(tmp_to_process, curr_n)
                end
            end
        end
    end
    global to_process = tmp_to_process
end

println(sum(seen_numbers))
