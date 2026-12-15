# Ruby: типы аргументов не декларируются при выполнении.
def first(items)
  items.first
end

p first([10, 20])
p first(["Ruby", "Zig"])
