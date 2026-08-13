package com.traceyourplace.model;

import java.math.BigDecimal;

public class Hostel {
    private int hostelId;
    private int adminId;
    private String hostelName;
    private String description;
    private String address;
    private String city;
    private String state;
    private String pincode;
    private BigDecimal rentPerMonth;
    private String roomType;
    private int totalRooms;
    private int availableRooms;
    private String facilities;
    private String nearColleges;
    private String imageUrl;

    // Default constructor
    public Hostel() {}

    // Parameterized constructor
    public Hostel(int adminId, String hostelName, String description, String address, 
                  String city, String state, String pincode, BigDecimal rentPerMonth, 
                  String roomType, int totalRooms, int availableRooms, 
                  String facilities, String nearColleges) {
        this.adminId = adminId;
        this.hostelName = hostelName;
        this.description = description;
        this.address = address;
        this.city = city;
        this.state = state;
        this.pincode = pincode;
        this.rentPerMonth = rentPerMonth;
        this.roomType = roomType;
        this.totalRooms = totalRooms;
        this.availableRooms = availableRooms;
        this.facilities = facilities;
        this.nearColleges = nearColleges;
    }

    // Getters and setters
    public int getHostelId() {
        return hostelId;
    }

    public void setHostelId(int hostelId) {
        this.hostelId = hostelId;
    }

    public int getAdminId() {
        return adminId;
    }

    public void setAdminId(int adminId) {
        this.adminId = adminId;
    }

    public String getHostelName() {
        return hostelName;
    }

    public void setHostelName(String hostelName) {
        this.hostelName = hostelName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getPincode() {
        return pincode;
    }

    public void setPincode(String pincode) {
        this.pincode = pincode;
    }

    public BigDecimal getRentPerMonth() {
        return rentPerMonth;
    }

    public void setRentPerMonth(BigDecimal rentPerMonth) {
        this.rentPerMonth = rentPerMonth;
    }

    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }

    public int getTotalRooms() {
        return totalRooms;
    }

    public void setTotalRooms(int totalRooms) {
        this.totalRooms = totalRooms;
    }

    public int getAvailableRooms() {
        return availableRooms;
    }

    public void setAvailableRooms(int availableRooms) {
        this.availableRooms = availableRooms;
    }

    public String getFacilities() {
        return facilities;
    }

    public void setFacilities(String facilities) {
        this.facilities = facilities;
    }

    public String getNearColleges() {
        return nearColleges;
    }

    public void setNearColleges(String nearColleges) {
        this.nearColleges = nearColleges;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    @Override
    public String toString() {
        return "Hostel{" +
                "hostelId=" + hostelId +
                ", adminId=" + adminId +
                ", hostelName='" + hostelName + '\'' +
                ", address='" + address + '\'' +
                ", city='" + city + '\'' +
                ", state='" + state + '\'' +
                ", rentPerMonth=" + rentPerMonth +
                ", roomType='" + roomType + '\'' +
                ", availableRooms=" + availableRooms +
                '}';
    }
}
