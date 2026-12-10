mazes = Vector{Vector{Vector{Char}}}()
curr_maze = Vector{Vector{Char}}()
open("input.txt", "r") do f
    for line in eachline(f)
        if line == ""
            push!(mazes, curr_maze)
            global curr_maze = Vector{Vector{Char}}()
        else
            push!(curr_maze, collect(line))
        end
    end
    push!(mazes, curr_maze)
end

dirs = [(-1, 0), (1, 0), (0, -1), (0, 1)]

paths = Vector{Vector{Vector{Vector{Tuple{Int, Int}}}}}()

function traverse(pos, path, maze_id, robot_id)
    for d in dirs
        new_pos = pos .+ d
        new_path = [path; [new_pos]]
        if !in(new_pos, path)
            if mazes[maze_id][new_pos[1]][new_pos[2]] == 'S'
                push!(paths[maze_id][robot_id], new_path)
            elseif mazes[maze_id][new_pos[1]][new_pos[2]] == '.'
                traverse(new_pos, new_path, maze_id, robot_id)
            end
        end
    end
end

for (maze_id, maze) in enumerate(mazes)
    robots = Vector{Tuple{Int}}()
    for j in 1:length(maze)
        tmp_indices = [(j, i) for i in findall(x -> x == '@', maze[j])]
        if length(tmp_indices) > 0
            robots = [robots; tmp_indices]
        end
    end
    push!(paths, Vector{Vector{Vector{Tuple{Int, Int}}}}())
    for (robot_id, r) in enumerate(robots)
        push!(paths[maze_id], Vector{Vector{Tuple{Int, Int}}}())
        traverse(r, [r], maze_id, robot_id)
    end
end

p1 = 1
for ps in paths
    global p1 *= sum([minimum([length(p) for p in pps])-1 for pps in ps])
end
println(p1)
