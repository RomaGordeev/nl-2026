local Counter = {}
Counter.__index = Counter

function Counter.new()
  return setmetatable({counts = {}}, Counter)
end

function Counter:add(word)
  self.counts[word] = (self.counts[word] or 0) + 1
end

local counter = Counter.new()
local filename = arg[1] or "words.txt"
for line in io.lines(filename) do
  for word in line:lower():gmatch("%a+") do
    counter:add(word)
  end
end

local words = {}
for word in pairs(counter.counts) do
  words[#words + 1] = word
end
table.sort(words, function(a, b)
  local first = counter.counts[a]
  local second = counter.counts[b]
  if first == second then return a < b end
  return first > second
end)

local function batches(size)
  return coroutine.wrap(function()
    local batch = {}
    for _, word in ipairs(words) do
      batch[#batch + 1] = ("%s=%d"):format(word, counter.counts[word])
      if #batch == size then
        coroutine.yield(batch)
        batch = {}
      end
    end
    if #batch > 0 then coroutine.yield(batch) end
  end)
end

for batch in batches(2) do
  print(table.concat(batch, "  "))
end
