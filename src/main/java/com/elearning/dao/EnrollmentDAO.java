package com.elearning.dao;

import com.elearning.model.Enrollment;
import com.elearning.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EnrollmentDAO {

    private Enrollment mapRow(ResultSet rs) throws SQLException {
        Enrollment e = new Enrollment();
        e.setId(rs.getInt("id"));
        e.setStudentId(rs.getInt("student_id"));
        e.setStudentName(rs.getString("student_name"));
        e.setCourseId(rs.getInt("course_id"));
        e.setCourseTitle(rs.getString("course_title"));
        e.setCourseThumbnail(rs.getString("thumbnail_url"));
        e.setInstructorName(rs.getString("instructor_name"));
        e.setCategoryName(rs.getString("category_name"));
        e.setEnrolledAt(rs.getTimestamp("enrolled_at"));
        e.setProgressPercent(rs.getInt("progress_percent"));
        e.setCompleted(rs.getBoolean("completed"));
        e.setCompletedAt(rs.getTimestamp("completed_at"));
        return e;
    }

    private static final String BASE_SELECT =
            "SELECT e.*, u.full_name AS student_name, co.title AS course_title, " +
            "co.thumbnail_url, inst.full_name AS instructor_name, cat.name AS category_name " +
            "FROM enrollments e " +
            "JOIN users u ON e.student_id = u.id " +
            "JOIN courses co ON e.course_id = co.id " +
            "JOIN users inst ON co.instructor_id = inst.id " +
            "JOIN categories cat ON co.category_id = cat.id ";

    public boolean isEnrolled(int studentId, int courseId) {
        String sql = "SELECT 1 FROM enrollments WHERE student_id = ? AND course_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setInt(2, courseId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean enroll(int studentId, int courseId) {
        if (isEnrolled(studentId, courseId)) return true;
        String sql = "INSERT INTO enrollments (student_id, course_id, progress_percent, completed) VALUES (?, ?, 0, FALSE)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setInt(2, courseId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Enrollment> findByStudent(int studentId) {
        List<Enrollment> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE e.student_id = ? ORDER BY e.enrolled_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Enrollment findOne(int studentId, int courseId) {
        String sql = BASE_SELECT + "WHERE e.student_id = ? AND e.course_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setInt(2, courseId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Enrollment> findRecent(int limit) {
        List<Enrollment> list = new ArrayList<>();
        String sql = BASE_SELECT + "ORDER BY e.enrolled_at DESC LIMIT ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void updateProgress(int studentId, int courseId, int percent, boolean completed) {
        String sql = completed
                ? "UPDATE enrollments SET progress_percent = ?, completed = TRUE, completed_at = COALESCE(completed_at, NOW()) WHERE student_id = ? AND course_id = ?"
                : "UPDATE enrollments SET progress_percent = ?, completed = FALSE, completed_at = NULL WHERE student_id = ? AND course_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, percent);
            ps.setInt(2, studentId);
            ps.setInt(3, courseId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public int countAll() {
        String sql = "SELECT COUNT(*) FROM enrollments";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countByInstructor(int instructorId) {
        String sql = "SELECT COUNT(*) FROM enrollments e JOIN courses c ON e.course_id = c.id WHERE c.instructor_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, instructorId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
