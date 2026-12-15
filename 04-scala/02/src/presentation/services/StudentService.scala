package presentation.services

import presentation.models.Student
import presentation.repositories.StudentRepository

class StudentService:
  private val repo = new StudentRepository

  export repo.findAll

  def passed: List[Student] =
    findAll().filter(_.score >= 60)
