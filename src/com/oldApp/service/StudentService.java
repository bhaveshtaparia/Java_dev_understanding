package src.com.oldApp.service;

import src.com.oldApp.dao.StudentDao;
import src.com.oldApp.model.Student;

import java.util.List;

public class StudentService {
    private final StudentDao studentDao = new StudentDao();

    public void add(int id, String name, int age){
        Student s= new Student(id,name,age);
        studentDao.addStudent(s);
    }
    public boolean remove(int id){
        return  studentDao.deleteStudent(id);
    }
    public List<Student> getAll(){
        return studentDao.getAllStudents();
    }
}
