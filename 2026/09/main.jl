board = Vector{Vector{Char}}()
open("input.txt", "r") do f
    for line in eachline(f)
        if length(board) == 0
            push!(board, collect(repeat("#", length(line)+2)))
        end
        push!(board, collect("#" * line * "#"))
    end
end

h = length(board)
w = length(board[1])

push!(board, collect(repeat("#", w)))

whitelists = Dict(
    '|' => [
        Dict(
            (-1, 0) => Set(['|', 'F', '7']),
            (1, 0) => Set(['|', 'L', 'J'])
        ),
        Dict(
            (0, -1) => Set(['|', 'J', '7', '#']),
            (0, 1) => Set(['|', 'L', 'F', '#'])
        ),
        Dict(
            (1, 0) => Set(['|', 'L', 'J']),
            (0, -1) => Set(['|', 'J', '7', '#']),
            (0, 1) => Set(['|', 'L', 'F', '#'])
        ),
        Dict(
            (-1, 0) => Set(['|', 'F', '7']),
            (0, -1) => Set(['|', 'J', '7', '#']),
            (0, 1) => Set(['|', 'L', 'F', '#'])
        )
    ],
    '-' => [
        Dict(
            (0, -1) => Set(['-', 'F', 'L']),
            (0, 1) => Set(['-', '7', 'J'])
        ),
        Dict(
            (-1, 0) => Set(['-', 'J', 'L', '#']),
            (1, 0) => Set(['-', '7', 'F', '#'])
        ),
        Dict(
            (0, 1) => Set(['-', '7', 'J']),
            (-1, 0) => Set(['-', 'J', 'L', '#']),
            (1, 0) => Set(['-', '7', 'F', '#'])
        ),
        Dict(
            (0, -1) => Set(['-', 'F', 'L']),
            (-1, 0) => Set(['-', 'J', 'L', '#']),
            (1, 0) => Set(['-', '7', 'F', '#'])
        )
    ],
    'F' => [
        Dict(
            (0, 1) => Set(['-', 'J', '7']),
            (1, 0) => Set(['|', 'L', 'J'])
        ),
        Dict(
            (-1, 0) => Set(['-', 'L', 'J', '#']),
            (0, -1) => Set(['|', '7', 'J', '#'])
        ),
        Dict(
            (-1, 0) => Set(['-', 'L', 'J', '#']),
            (0, -1) => Set(['|', '7', 'J', '#']),
            (0, 1) => Set(['-', 'J', '7'])
        ),
        Dict(
            (-1, 0) => Set(['-', 'L', 'J', '#']),
            (0, -1) => Set(['|', '7', 'J', '#']),
            (1, 0) => Set(['|', 'L', 'J'])
        )
    ],
    '7' => [
        Dict(
            (0, -1) => Set(['-', 'L', 'F']),
            (1, 0) => Set(['|', 'L', 'J'])
        ),
        Dict(
            (0, 1) => Set(['|', 'L', 'F', '#']),
            (-1, 0) => Set(['-', 'L', 'J', '#'])
        ),
        Dict(
            (0, 1) => Set(['|', 'L', 'F', '#']),
            (-1, 0) => Set(['-', 'L', 'J', '#']),
            (1, 0) => Set(['|', 'L', 'J'])
        ),
        Dict(
            (0, 1) => Set(['|', 'L', 'F', '#']),
            (-1, 0) => Set(['-', 'L', 'J', '#']),
            (0, -1) => Set(['-', 'L', 'F'])
        )
    ],
    'L' => [
        Dict(
            (-1, 0) => Set(['|', '7', 'F']),
            (0, 1) => Set(['-', '7', 'J'])
        ),
        Dict(
            (0, -1) => Set(['|', 'J', '7', '#']),
            (1, 0) => Set(['-', 'F', '7', '#'])
        ),
        Dict(
            (0, -1) => Set(['|', 'J', '7', '#']),
            (1, 0) => Set(['-', 'F', '7', '#']),
            (0, 1) => Set(['-', '7', 'J'])
        ),
        Dict(
            (0, -1) => Set(['|', 'J', '7', '#']),
            (1, 0) => Set(['-', 'F', '7', '#']),
            (-1, 0) => Set(['|', '7', 'F'])
        )
    ],
    'J' => [
        Dict(
            (0, -1) => Set(['-', 'F', 'L']),
            (-1, 0) => Set(['|', '7', 'F'])
        ),
        Dict(
            (0, 1) => Set(['|', 'F', 'L', '#']),
            (1, 0) => Set(['-', 'F', '7', '#'])
        ),
        Dict(
            (0, 1) => Set(['|', 'F', 'L', '#']),
            (1, 0) => Set(['-', 'F', '7', '#']),
            (0, -1) => Set(['-', 'F', 'L'])
        ),
        Dict(
            (0, 1) => Set(['|', 'F', 'L', '#']),
            (1, 0) => Set(['-', 'F', '7', '#']),
            (-1, 0) => Set(['|', '7', 'F'])
        )
    ]
)

while true
    is_same = true
    for i in 2:h
        for j in 2:w
            if board[i][j] == '.'
                for (k, v) in whitelists
                    if any([all([in(board[i+rk[1]][j+rk[2]], rv) for (rk, rv) in rd]) for rd in v])
                        global board[i][j] = k
                        # println(i, " | ",  j, " | ", k)
                        is_same = false
                        break
                    end
                end
            end
        end
    end

    if is_same
        break
    end
end

print_times = Dict(
    '.' => 0,
    '#' => 0,
    '|' => 2,
    '-' => 3,
    'F' => 5,
    '7' => 7,
    'L' => 11,
    'J' => 13,
)

score = sum([sum([print_times[board[i][j]]*(1 + (i-2) + 1000 * (j-2)) for j in 2:w]) for i in 2:h])

println(score)

# TODO pt2 - remember that each whitelist vectors first entry is the positive rule for both ends
