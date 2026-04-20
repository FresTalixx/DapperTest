using Dapper;
using DapperTest.Models;
using Microsoft.Data.SqlClient;

/*
 * Написати консульну програму
 * Щоб додавати оцінки студентам
 * 
 * А також виводити список студентів з середнім балом, відсортованим за спаданням середнього балу.
 * 
 */



var connectionString = "Data Source=(localdb)\\ProjectModels;Initial Catalog=DapperStudentGradesDB;Integrated Security=True;Pooling=False;Connect Timeout=30";

using var connection = new SqlConnection(connectionString);




Console.WriteLine("1. Add a grade to a student by id, 2. Show all students");
int choice = int.Parse(Console.ReadLine()!);

switch (choice)
{
    case 1:
        {
            var sqlStudents = "SELECT s.Id, s.FirstName, s.LastName FROM Students s";
            var students = connection.Query<Student>(sqlStudents).ToList();

            foreach (var student in students)
            {
                Console.WriteLine($"{student.Id}: {student.FirstName} {student.LastName}");
            }

            Console.WriteLine("Enter the student id: ");
            var Id = int.Parse(Console.ReadLine()!);

            Console.WriteLine("Enter the grade: ");
            var Grade = int.Parse(Console.ReadLine()!);


            var sqlGrade = """
                INSERT INTO Grades
                VALUES (@StudentId, @Grade, GETDATE()) 
                """;

            connection.Execute(sqlGrade, new { StudentId = Id, Grade = Grade});

            break;
        }

    case 2:
        {
            var sqlStudents = """
                SELECT s.Id, s.FirstName, s.LastName, AVG(CAST(g.Grade AS decimal(18, 2))) AS AverageGrade
                FROM Students s
                LEFT JOIN Grades g ON s.Id = g.StudentId
                GROUP BY s.Id, s.FirstName, s.LastName
                ORDER BY AverageGrade DESC
                """;
            var students = connection.Query<Student>(sqlStudents).ToList();

            foreach (var student in students)
            {
                Console.WriteLine($"{student.Id}: {student.FirstName} {student.LastName} - {student.AverageGrade}");
            }

            break;
        }
        
}
