package dao;

import model.Student;
import util.JPAUtil;

import javax.persistence.*;
import java.util.List;

public class StudentDAO {

    public void saveStudent(Student student) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        tx.begin();
        em.persist(student);
        tx.commit();
        em.close();
    }

    public List<Student> getAllStudents() {
        EntityManager em = JPAUtil.getEntityManager();
        List<Student> list =
            em.createQuery("from Student", Student.class).getResultList();
        em.close();
        return list;
    }

    public Student getStudentById(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        Student s = em.find(Student.class, id);
        em.close();
        return s;
    }

    public void updateStudent(Student student) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        tx.begin();
        em.merge(student);
        tx.commit();
        em.close();
    }

    public void deleteStudent(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        tx.begin();
        Student s = em.find(Student.class, id);
        if (s != null) em.remove(s);
        tx.commit();
        em.close();
    }
}
