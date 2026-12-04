#!/usr/bin/env ruby

input = $stdin.readlines(chomp: true)

ids = input.map(&:to_i)
  .tally
  .sort_by { |k, v| -v }
  .map(&:first)

puts(ids.first(3).reduce(&:*))
puts(ids.last(3).reduce(&:*))
