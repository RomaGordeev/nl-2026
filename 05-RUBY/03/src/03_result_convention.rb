def divide(a, b)
  return [:error, "division by zero"] if b.zero?

  [:ok, a.fdiv(b)]
end

p divide(10, 2)
p divide(10, 0)
