# Презентация 2. Запуск (из папки 02)

Каждый файл запускается так (Docker):
    docker run -it --rm -e LC_ALL=C.UTF-8 -v "$PWD":/app -w /app clojure:tools-deps clojure -M src/01_higher_order.clj
Локально: clojure -M src/01_higher_order.clj    (нужны Java и Clojure CLI, Clojure 1.12.x)

Мини-проект shop (пространства имён, deps.edn). Запускать из папки src/shop:
    clojure -M -m shop.core
    clojure -M -e "(require 'shop.core-test) (clojure.test/run-tests 'shop.core-test)"

Если вместо русских букв видны «?»: export LC_ALL=C.UTF-8 (в Docker: -e LC_ALL=C.UTF-8).
