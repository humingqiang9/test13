public class StudentInfo {

    // Private member variables to store student information
    private String name;
    private int age;
    private String studentId;
    private double gpa;

    // Constructor to initialize the student object
    public StudentInfo(String name, int age, String studentId, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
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
        }
    }

    // Getter method for studentId
    public String getStudentId() {
        return studentId;
    }

    // Setter method for studentId
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    // Getter method for gpa
    public double getGpa() {
        return gpa;
    }

    // Setter method for gpa
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // Basic validation
            this.gpa = gpa;
        }
    }

    // A method to display student information
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + this.name);
        System.out.println("Age: " + this.age);
        System.out.println("Student ID: " + this.studentId);
        System.out.println("GPA: " + this.gpa);
    }

    // Main method to test the class
    public static void main(String[] args) {
        StudentInfo student1 = new StudentInfo("Alice Johnson", 20, "S12345", 3.85);
        student1.displayInfo();

        System.out.println("\nUpdating GPA...");
        student1.setGpa(3.95);
        student1.displayInfo();
    }
}