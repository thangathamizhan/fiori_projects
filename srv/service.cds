using {db} from '../db/schema';


service MyService {

    entity person as projection on db.Person{
        *,
      virtual  progressCritcality:Integer

    } actions{
        
    action increaseSalary(amount:String) returns String ;       
    };

    entity department as projection on db.Department; 

    entity projects as projection on db.Project;

    action getTotalSalary()  returns Integer;   

   
   










}    



