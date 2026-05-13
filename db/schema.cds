namespace  db;


entity Person  {

key Id:String;
personName:String;
age:Integer;
criticality:String;
salary:Integer;
department:Association to Department;
projectCompletion   : Integer;    
Date_of_joining:Timestamp;
attachment:LargeBinary @Core.MediaType:filetype
@Core.ContentDisposition.Type : 'inline';
filetype:String(100);
fileName:String(255);

projects             : Composition of many Project
                         on projects.person = $self;

}  ;             


   entity Department {

    key depId :String;
    departmentName:String;
    person:Association to many Person on person.department = $self;

   }

   entity Project {
  key ID        : UUID;
  projectName   : String;
  role          : String;
  startDate     : Date;
  endDate       : Date;

  person        : Association to Person;
}