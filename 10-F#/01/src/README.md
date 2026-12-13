# F# — часть 1

Требуется .NET SDK 10.0. Команды из корня репозитория:

```sh
cd "10-F#/01/src"
dotnet restore Examples.fsproj
dotnet build Examples.fsproj
dotnet run --project Examples.fsproj
```

Файлы `.fs` компилируются в составе проекта; `dotnet fsi script.fsx` не требуется.

Docker (из `10-F#/01/src`):

```sh
docker build -t fsharp-part1 .
docker run --rm fsharp-part1
```

Замыкание `counter` на слайде 16 создаёт два независимых счётчика; ожидаемые значения `1 2 101`.
