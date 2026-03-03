package com.example.buivanloi.service;

import com.example.buivanloi.model.Student;
import com.example.buivanloi.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class StudentService {

    @Autowired
    private StudentRepository studentRepository;

    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    public Optional<Student> getStudentById(Integer id) {
        return studentRepository.findById(id);
    }

    public Student saveStudent(Student student) {
        return studentRepository.save(student);
    }

    public Student updateStudent(Student student) {
        return studentRepository.save(student);
    }

    public void deleteStudent(Integer id) {
        studentRepository.deleteById(id);
    }

    public List<Student> searchStudents(String name) {
        if (name == null || name.trim().isEmpty()) {
            return getAllStudents();
        }
        return studentRepository.searchByName(name);
    }

    public Long getTotalStudents() {
        return studentRepository.count();
    }

    public List<Student> getStudentsByClass(String className) {
        if (className == null || className.trim().isEmpty()) {
            return getAllStudents();
        }
        return studentRepository.findByClassName(className);
    }
}
