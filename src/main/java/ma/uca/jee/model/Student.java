package ma.uca.jee.model;

public class Student {
    private int id;
    private String firstName;
    private String lastName;
    private String email;
    private int age;

    public Student() {}
    public Student(int id, String firstName, String lastName, String email, int age) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.age = age;
    }

    public int    getId()                { return id; }
    public void   setId(int id)          { this.id = id; }
    public String getFirstName()         { return firstName; }
    public void   setFirstName(String s) { this.firstName = s; }
    public String getLastName()          { return lastName; }
    public void   setLastName(String s)  { this.lastName = s; }
    public String getEmail()             { return email; }
    public void   setEmail(String s)     { this.email = s; }
    public int    getAge()               { return age; }
    public void   setAge(int age)        { this.age = age; }
}
