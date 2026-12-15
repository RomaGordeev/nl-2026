local scores = require("scores")

local function report(values)
  local ok, result = pcall(scores.average, values)
  if not ok then
    print("Ошибка:", result)
    return
  end
  if result >= 7 then
    print(("Зачёт: средний балл %.1f"):format(result))
  else
    print(("Незачёт: средний балл %.1f"):format(result))
  end
end

report({8, 6, 10})
report({8, "нет", 10})
report({5, 6})
