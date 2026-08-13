package com.traceyourplace.model;

public class Student {
    private int studentId;
    private String fullName;
    private String email;
    private String password;
    private String phone;
    private String collegeName;

    // Default constructor
    public Student() {}

    // Parameterized constructor
    public Student(String fullName, String email, String password, String phone, String collegeName) {
        this.fullName = fullName;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.collegeName = collegeName;
    }

    // Getters and setters
    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getCollegeName() {
        return collegeName;
    }

    public void setCollegeName(String collegeName) {
        this.collegeName = collegeName;
    }

    @Override
    public String toString() {
        return "Student{" +
                "studentId=" + studentId +
                ", fullName='" + fullName + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", collegeName='" + collegeName + '\'' +
                '}';
    }
}
