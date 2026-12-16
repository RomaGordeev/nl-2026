import DemoCore

var tasks = [
    StudyTask(title: "Синтаксис"),
    StudyTask(title: "Типы"),
    StudyTask(title: "Функции"),
]
tasks[0].finish()
tasks[1].finish()
print(summary(tasks))
