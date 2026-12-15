require "rbconfig"

worker = 'n = Integer(ARGV[0]); puts (1..n).sum { |i| i * i }'

pids = [1_000_000, 2_000_000].map do |n|
  Process.spawn(RbConfig.ruby, "-e", worker, n.to_s)
end

pids.each do |pid|
  Process.wait(pid)
  abort "Worker failed" unless $?.success?
end
