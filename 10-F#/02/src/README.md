# F# — часть 2

Требуется .NET SDK 10.0. Команды из корня репозитория:

```sh
cd "10-F#/02/src"
dotnet restore Examples.fsproj
dotnet build Examples.fsproj
dotnet run --project Examples.fsproj
```

Файлы `.fs` компилируются в составе проекта; `dotnet fsi script.fsx` не требуется.

При запуске введите имя и нажмите Enter. Для автоматической проверки в Bash: `printf 'Ada\n' | dotnet run --project Examples.fsproj`. Файл `hello.txt` создаётся программой в рабочем каталоге.
