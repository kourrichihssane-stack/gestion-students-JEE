package ma.uca.jee.dao;

import ma.uca.jee.model.Student;
import java.util.List;

public interface StudentDAO {
    List<Student> findAll();
    Student       findById(int id);
    void          add(Student s);
    void          update(Student s);
    void          delete(int id);
}
