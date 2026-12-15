# Явное перемещение строки (слайд 9).
from p05_ownership import takeOwnership

proc run*() =
  echo "=== 05. Явное перемещение ==="
  var myStr = "hello"
  takeOwnership(move(myStr))
  echo "Длина myStr после move: ", myStr.len

when isMainModule:
  run()
