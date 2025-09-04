--4. Use Ranking Function: 
/*
1. Identifying the Top Topics by the Number of Courses: 
• Use the "Topic" and "Course" tables to count the number of courses available for each topic. 
• Rank the topics based on the count of courses and identify the most popular topics with the highest number of courses. 
*/  
Use ITI

With TopTopics_Course As 
 (
   Select Tpc.Top_Id, Tpc.Top_Name,
          Count(Crs.Crs_Id) Over(Partition BY Tpc.Top_Id, Tpc.Top_Name) As Courses_No
          From Topic Tpc,Course Crs 
          Where Tpc.Top_Id = Crs.Top_Id
 )
   Select Distinct Top_Id,Top_Name,Courses_No,
          Rank() Over (Order BY Courses_No Desc) As RankedTopics
          From TopTopics_Course
          Order BY Courses_No Desc




/*
2. Finding Students with the Highest Overall Grades: 
• Use the "Stud_Course" table to calculate the total grades for each student across all courses. 
• Rank the students based on their total grades and identify the students with the highest overall grades. 
*/  




With HighStudents_Grades As 
    (
     Select St_Id,Sum(grade) Over (Partition BY St_Id) As Std_Total_Grade
     From Stud_Course
   )
   
    Select Distinct  St_Id, Std_Total_Grade, Rank() Over (Order BY Std_Total_Grade Desc) AS RankedGrades
    From HighStudents_Grades 


/*5. Try Full , Differential , Transactional Backups. 
*/

-- using ITI DB =>i will apply Full Backup
-- I will Apply Differential - Transactions Backups => on Topic Table
