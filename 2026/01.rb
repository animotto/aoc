#!/usr/bin/env ruby

input = $stdin.readlines(chomp: true)

ids = {}
input.each do |id|
  id = id.to_i
  ids[id].nil? && ids[id] = 0
  ids[id] += 1
end

ids = ids.sort_by { |k, v| -v }
puts(ids[0][0] * ids[1][0] * ids[2][0])
puts(ids[-1][0] * ids[-2][0] * ids[-3][0])
