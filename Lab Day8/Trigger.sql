--Day 8 Lab
/*1. Create an Audit table with the following structure  
ProjectNo  	UserName  	ModifiedDate  	Location_Old  	Location_New  
P1       	Dbo  	    2008-01-31 	    Cairo  	        Minia  
*/

/*This table will be used to audit the update trials on the PLocation column (Project table, Company DB)  
Example: 
If a user updated the PLocation column then the project number, user name that made that update, the date of the modification and the value of the old Location and value of the new Location will be inserted into the Audit table 
Note: This process will take place only if the user updated the PLocation column 
*/

Use SD37_Company
Go

Create Table Audit_Table (
    ProjectNo Nvarchar(50),
    UserName Nvarchar(50) ,
    ModifiedDate DateTime NOT NULL DEFAULT GETDATE(),
    Location_Old Nvarchar(50),
    Location_New Nvarchar(50)
);

Go

Select * from Project
Go

Create Or Alter Trigger trg_Project_PLocation_Audit
ON Project
After UPDATE
As
Begin    
    If (UPDATE(PLocation))
    Begin
         Insert Into Audit_Table (ProjectNo, UserName, ModifiedDate, Location_Old, Location_New)
        Values(
               (Select ProjectNo From inserted),
                  SUSER_SNAME(),
                  GETDATE(),
               (Select PLocation From deleted),      
               (Select PLocation From inserted)      
        );	      
    End
End;




update Project
set PLocation = 'Beni-Suef'
where ProjectNo = 3

select * from Project
select * from Audit_table


Go


/*
 2. Create a trigger that prevents the insertion Process for Employee table in March [Company DB]. 
*/    
use SD37_Company	
Go

Create or Alter Trigger Trg_PreventInsert
on Company.Employee
Instead of Insert
as
Begin 
   If (Month(GetDate()) = 3)
   Begin
       Print 'You can’t Insert Into Table During March.'
	   Rollback
   End
   Else
   Begin
       Insert Into Company.Employee(EmpNo, Emp_Fname,Emp_Lname, DeptNo, Salary)
       Select * From inserted;
    End
End
Go



/*
3. Create a trigger to prevent anyone from inserting a new record in the Department table [ITI DB] 
“Print a message for user to tell him that he can’t insert a new record in that table” 
*/


Use ITI
Go


Create or Alter Trigger Trg_PreventInsertNewRecord
on Department
Instead of Insert
as 
Begin 
   Print ('You can’t Insert a new record in that table');
   RollBack
End 


Insert Into Department
Values (80,'AI','Artificial Intelligence','BNS',101,Null)



