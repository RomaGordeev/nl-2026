package presentation.repositories

import presentation.models.Student
import scala.collection.mutable.{Map => MutableMap}

class StudentRepository:
  private val students: MutableMap[String, Student] = MutableMap(
    "Anna" -> Student("Anna", 95),
    "Max" -> Student("Max", 48),
    "Bob" -> Student("Bob", 72)
  )

  def findAll(): List[Student] =
    students.values.toList.sortBy(_.name)
