local M = {}

function M.average(scores)
  assert(#scores > 0, "пустой список оценок")
  local total = 0
  for index, score in ipairs(scores) do
    assert(type(score) == "number" and score >= 0 and score <= 10,
           ("некорректная оценка №%d"):format(index))
    total = total + score
  end
  return total / #scores
end

return M
