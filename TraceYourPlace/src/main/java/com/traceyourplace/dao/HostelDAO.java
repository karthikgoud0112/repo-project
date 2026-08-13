package com.traceyourplace.dao;

import com.traceyourplace.model.Hostel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;

public class HostelDAO {

    /**
     * Add a new hostel
     * @param hostel Hostel object to add
     * @return true if addition successful, false otherwise
     */
    public boolean addHostel(Hostel hostel) {
        String sql = "INSERT INTO hostels (admin_id, hostel_name, description, address, city, state, pincode, " +
                    "rent_per_month, room_type, total_rooms, available_rooms, facilities, near_colleges, image_url) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, hostel.getAdminId());
            preparedStatement.setString(2, hostel.getHostelName());
            preparedStatement.setString(3, hostel.getDescription());
            preparedStatement.setString(4, hostel.getAddress());
            preparedStatement.setString(5, hostel.getCity());
            preparedStatement.setString(6, hostel.getState());
            preparedStatement.setString(7, hostel.getPincode());
            preparedStatement.setBigDecimal(8, hostel.getRentPerMonth());
            preparedStatement.setString(9, hostel.getRoomType());
            preparedStatement.setInt(10, hostel.getTotalRooms());
            preparedStatement.setInt(11, hostel.getAvailableRooms());
            preparedStatement.setString(12, hostel.getFacilities());
            preparedStatement.setString(13, hostel.getNearColleges());
            preparedStatement.setString(14, hostel.getImageUrl());

            int result = preparedStatement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Get all hostels
     * @return List of all hostels
     */
    public List<Hostel> getAllHostels() {
        List<Hostel> hostels = new ArrayList<>();
        String sql = "SELECT * FROM hostels ORDER BY created_at DESC";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql);
             ResultSet resultSet = preparedStatement.executeQuery()) {

            while (resultSet.next()) {
                Hostel hostel = mapResultSetToHostel(resultSet);
                hostels.add(hostel);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return hostels;
    }

    /**
     * Search hostels by city
     * @param city City to search in
     * @return List of hostels in the specified city
     */
    public List<Hostel> searchHostelsByCity(String city) {
        List<Hostel> hostels = new ArrayList<>();
        String sql = "SELECT * FROM hostels WHERE LOWER(city) LIKE LOWER(?) AND available_rooms > 0 ORDER BY rent_per_month ASC";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, "%" + city + "%");
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Hostel hostel = mapResultSetToHostel(resultSet);
                hostels.add(hostel);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return hostels;
    }

    /**
     * Search hostels by college name
     * @param collegeName College name to search near
     * @return List of hostels near the specified college
     */
    public List<Hostel> searchHostelsByCollege(String collegeName) {
        List<Hostel> hostels = new ArrayList<>();
        String sql = "SELECT * FROM hostels WHERE LOWER(near_colleges) LIKE LOWER(?) AND available_rooms > 0 ORDER BY rent_per_month ASC";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, "%" + collegeName + "%");
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Hostel hostel = mapResultSetToHostel(resultSet);
                hostels.add(hostel);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return hostels;
    }

    /**
     * Get hostels by admin ID
     * @param adminId Admin ID
     * @return List of hostels owned by the admin
     */
    public List<Hostel> getHostelsByAdminId(int adminId) {
        List<Hostel> hostels = new ArrayList<>();
        String sql = "SELECT * FROM hostels WHERE admin_id = ? ORDER BY created_at DESC";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, adminId);
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Hostel hostel = mapResultSetToHostel(resultSet);
                hostels.add(hostel);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return hostels;
    }

    /**
     * Get hostel by ID
     * @param hostelId Hostel ID
     * @return Hostel object if found, null otherwise
     */
    public Hostel getHostelById(int hostelId) {
        String sql = "SELECT * FROM hostels WHERE hostel_id = ?";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, hostelId);
            ResultSet resultSet = preparedStatement.executeQuery();

            if (resultSet.next()) {
                return mapResultSetToHostel(resultSet);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Update hostel information
     * @param hostel Hostel object with updated information
     * @return true if update successful, false otherwise
     */
    public boolean updateHostel(Hostel hostel) {
        String sql = "UPDATE hostels SET hostel_name = ?, description = ?, address = ?, city = ?, state = ?, " +
                    "pincode = ?, rent_per_month = ?, room_type = ?, total_rooms = ?, available_rooms = ?, " +
                    "facilities = ?, near_colleges = ?, image_url = ? WHERE hostel_id = ? AND admin_id = ?";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, hostel.getHostelName());
            preparedStatement.setString(2, hostel.getDescription());
            preparedStatement.setString(3, hostel.getAddress());
            preparedStatement.setString(4, hostel.getCity());
            preparedStatement.setString(5, hostel.getState());
            preparedStatement.setString(6, hostel.getPincode());
            preparedStatement.setBigDecimal(7, hostel.getRentPerMonth());
            preparedStatement.setString(8, hostel.getRoomType());
            preparedStatement.setInt(9, hostel.getTotalRooms());
            preparedStatement.setInt(10, hostel.getAvailableRooms());
            preparedStatement.setString(11, hostel.getFacilities());
            preparedStatement.setString(12, hostel.getNearColleges());
            preparedStatement.setString(13, hostel.getImageUrl());
            preparedStatement.setInt(14, hostel.getHostelId());
            preparedStatement.setInt(15, hostel.getAdminId());

            int result = preparedStatement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Delete hostel
     * @param hostelId Hostel ID to delete
     * @param adminId Admin ID (for security)
     * @return true if deletion successful, false otherwise
     */
    public boolean deleteHostel(int hostelId, int adminId) {
        String sql = "DELETE FROM hostels WHERE hostel_id = ? AND admin_id = ?";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, hostelId);
            preparedStatement.setInt(2, adminId);

            int result = preparedStatement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Create callback request
     * @param studentId Student ID requesting callback
     * @param hostelId Hostel ID
     * @param adminId Admin ID
     * @param studentPhone Student phone number
     * @param message Optional message
     * @return true if callback request created successfully
     */
    public boolean createCallbackRequest(int studentId, int hostelId, int adminId, String studentPhone, String message) {
        String sql = "INSERT INTO callbacks (student_id, hostel_id, admin_id, student_phone, message) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, studentId);
            preparedStatement.setInt(2, hostelId);
            preparedStatement.setInt(3, adminId);
            preparedStatement.setString(4, studentPhone);
            preparedStatement.setString(5, message);

            int result = preparedStatement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Helper method to map ResultSet to Hostel object
     * @param resultSet ResultSet from database query
     * @return Hostel object
     * @throws SQLException if there's an error reading from ResultSet
     */
    private Hostel mapResultSetToHostel(ResultSet resultSet) throws SQLException {
        Hostel hostel = new Hostel();
        hostel.setHostelId(resultSet.getInt("hostel_id"));
        hostel.setAdminId(resultSet.getInt("admin_id"));
        hostel.setHostelName(resultSet.getString("hostel_name"));
        hostel.setDescription(resultSet.getString("description"));
        hostel.setAddress(resultSet.getString("address"));
        hostel.setCity(resultSet.getString("city"));
        hostel.setState(resultSet.getString("state"));
        hostel.setPincode(resultSet.getString("pincode"));
        hostel.setRentPerMonth(resultSet.getBigDecimal("rent_per_month"));
        hostel.setRoomType(resultSet.getString("room_type"));
        hostel.setTotalRooms(resultSet.getInt("total_rooms"));
        hostel.setAvailableRooms(resultSet.getInt("available_rooms"));
        hostel.setFacilities(resultSet.getString("facilities"));
        hostel.setNearColleges(resultSet.getString("near_colleges"));
        hostel.setImageUrl(resultSet.getString("image_url"));
        return hostel;
    }
}
