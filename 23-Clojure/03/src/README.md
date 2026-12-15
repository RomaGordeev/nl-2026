# Презентация 3. Запуск (из папки 03)

Docker:
    docker run -it --rm -e LC_ALL=C.UTF-8 -v "$PWD":/app -w /app clojure:tools-deps clojure -M src/01_futures_promises.clj
Локально: clojure -M src/01_futures_promises.clj    (Java и Clojure CLI, Clojure 1.12.x)

Пример с core.async (нужна зависимость из deps.edn), запускать из папки src/04_core_async:
    clojure -M core.clj
Версию библиотеки в deps.edn проверьте на Maven Central.

Если вместо русских букв видны «?»: export LC_ALL=C.UTF-8 (в Docker: -e LC_ALL=C.UTF-8).
