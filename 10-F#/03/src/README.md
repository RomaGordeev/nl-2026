# F# — часть 3

Требуется .NET SDK 10.0. Команды из корня репозитория:

```sh
cd "10-F#/03/src"
dotnet restore Examples.fsproj
dotnet build Examples.fsproj
dotnet run --project Examples.fsproj
```

Файлы `.fs` компилируются в составе проекта; `dotnet fsi script.fsx` не требуется.

Порядок компиляции задан в `Examples.fsproj`: `Domain.fs` → `MathTools.fsi` → `MathTools.fs` → `Services.fs` → `examples.fs` → `Program.fs`. Сигнатура предшествует реализации. Пример `data.bin` создаёт временный файл из трёх байтов и удаляет его после закрытия потока.

Отдельный пример NuGet (из `10-F#/03/src`):

```sh
dotnet restore nuget-demo/PackageDemo.fsproj
dotnet run --project nuget-demo/PackageDemo.fsproj
```

Пакет `Newtonsoft.Json` версии `13.0.3` указан в `PackageDemo.fsproj`. Чтобы воспроизвести подключение пакета в проекте .NET 10, используется `dotnet package add Newtonsoft.Json --version 13.0.3 --project nuget-demo/PackageDemo.fsproj`. Для восстановления пакетов необходим доступ к NuGet.
