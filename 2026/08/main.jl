conf = Dict{String, Any}()
open("input.txt", "r") do f
    for line in eachline(f)
        parts = split(line, ": ")
        conf[parts[1]] = parts[2]
    end
end

conf["Password start"] = parse(Int, conf["Password start"])
conf["Password length"] = parse(Int, conf["Password length"])

tmp_pass = conf["Seed"]

step = 1
while length(tmp_pass) < (conf["Password start"] + conf["Password length"])
    global tmp_pass *= reverse(tmp_pass[step:max(1, step+step-1)])
    global step += 1
    # println(tmp_pass)
end
println(tmp_pass[conf["Password start"]:conf["Password start"] + conf["Password length"] - 1])

# TODO: brute force not ftw. need an actual solution
# conf["Password start"] += 100000000000000
# while length(tmp_pass) < (conf["Password start"] + conf["Password length"])
#     global tmp_pass *= reverse(tmp_pass[step:max(1, step+step-1)])
#     global step += 1
#     # println(tmp_pass)
# end
# println(tmp_pass[conf["Password start"]:conf["Password start"] + conf["Password length"] - 1])
