// This Java class represents a Student with basic information and methods.

public class Student {
    // Private member variables to store student information
    private String name;
    private int age;
    private String grade;

    // Constructor to initialize a Student object
    public Student(String name, int age, String grade) {
        this.name = name;
        this.age = age;
        this.grade = grade;
    }

    // Getter method for name
    public String getName() {
        return name;
    }

    // Setter method for name
    public void setName(String name) {
        this.name = name;
    }

    // Getter method for age
    public int getAge() {
        return age;
    }

    // Setter method for age
    public void setAge(int age) {
        if (age > 0) { // Basic validation
            this.age = age;
        } else {
            System.out.println("Age must be positive.");
        }
    }

    // Getter method for grade
    public String getGrade() {
        return grade;
    }

    // Setter method for grade
    public void setGrade(String grade) {
        this.grade = grade;
    }

    // A method to display student information
    public void displayInfo() {
        System.out.println("Student Name: " + this.name);
        System.out.println("Student Age: " + this.age);
        System.out.println("Student Grade: " + this.grade);
    }

    // Main method to demonstrate the Student class
    public static void main(String[] args) {
        // Create a new Student object
        Student student1 = new Student("Alice Johnson", 20, "A");

        // Display the student's information
        student1.displayInfo();

        // Modify the student's age using the setter method
        student1.setAge(21);

        // Display the updated information
        System.out.println("\nAfter updating age:");
        student1.displayInfo();
    }
}