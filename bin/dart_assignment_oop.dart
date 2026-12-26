import 'dart:io';

class Employee{
    // Attributes:
    String name;
    String nationalID;
    static double salary = 1500;
    String gender;
    int availableVacations;
    static double deductionPerDay = 85.5;
    int availablePermissionHours;
    static double deductionPerHour = 15.5;
    double actualSalary;
    
    // Constructor:
    Employee(this.name, this.nationalID, this.gender){ 
        this.availableVacations = 15;
        this.availablePermissionHours = 20;
    }
    
    // Setters and Getters:
    void setName(String name){ this.name = name; }
    String getName(){ return this.name; }
    void setNationalID(String nationalID){ this.nationalID = nationalID; }
    String getNationalID(){ return this.nationalID; }
    void setGender(String gender){ this.gender = gender; }
    String getGender(){ return this.gender; }
    void setAvailableVacations(int availableVacations){ this.availableVacations = availableVacations; }
    int getAvailableVacations(){ return this.availableVacations; }
    void setAvailablePermissionHours(int availablePermissionHours){ this.availablePermissionHours = availablePermissionHours; }
    int getAvailablePermissionHours(){ return this.availablePermissionHours; }
    void setSalary(double actualSalary){ this.actualSalary = actualSalary; }
    double getSalary(){ return this.actualSalary; }
    
    // Views
    void view(){
        print('Employee Name: ${this.name}');
        print('Employee ID: ${this.nationalID}');
    }
    void viewDetailed(){
        this.view();
        print('Employee Gender: ${this.gender}');
        print('Employee Available Vacations: ${this.availableVacations}');
        print('Employee Available Permission Hours: ${this.availablePermissionHours}');
    }
    
    // Calculate Salary:
    // double calculateActualSalary(){}
    
    // Reset:
    void freeAll(){
        this.availableVacations = 15;
        this.availablePermissionHours = 20;
    }
    
    // Take Methods:
    void takeVacation(int days){
        if( (this.availableVacations-days)>0 ) this.availableVacations -= days;
        else this.actualSalary = this.actualSalary - (deductionPerDay * days);
    }
    void takePermission(int hours){
        if( (this.availablePermissionHours-hours)>0 ) this.availablePermissionHours -= hours;
        else this.actualSalary = this.actualSalary - (deductionPerHour * hours);
    }
}  

void main() {
    Employee emp1 = Employee("Ramy", "1104H", "m");
    
}




