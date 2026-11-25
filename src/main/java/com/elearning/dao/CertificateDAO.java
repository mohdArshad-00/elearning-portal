package com.elearning.dao;

import com.elearning.model.Certificate;
import com.elearning.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class CertificateDAO {

    private static final String BASE_SELECT =
            "SELECT cert.*, u.full_name AS student_name, co.title AS course_title, inst.full_name AS instructor_name " +
            "FROM certificates cert " +
            "JOIN users u ON cert.student_id = u.id " +
            "JOIN courses co ON cert.course_id = co.id " +
            "JOIN users inst ON co.instructor_id = inst.id ";

    private Certificate mapRow(ResultSet rs) throws SQLException {
        Certificate c = new Certificate();
        c.setId(rs.getInt("id"));
        c.setStudentId(rs.getInt("student_id"));
        c.setStudentName(rs.getString("student_name"));
        c.setCourseId(rs.getInt("course_id"));
        c.setCourseTitle(rs.getString("course_title"));
        c.setInstructorName(rs.getString("instructor_name"));
        c.setCertificateCode(rs.getString("certificate_code"));
        c.setIssuedAt(rs.getTimestamp("issued_at"));
        return c;
    }

    public void issueIfNotExists(int studentId, int courseId) {
        String checkSql = "SELECT id FROM certificates WHERE student_id = ? AND course_id = ?";
        String insertSql = "INSERT INTO certificates (student_id, course_id, certificate_code) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement psCheck = con.prepareStatement(checkSql)) {
            psCheck.setInt(1, studentId);
            psCheck.setInt(2, courseId);
            try (ResultSet rs = psCheck.executeQuery()) {
                if (rs.next()) return;
            }
            String code = "ELP-" + java.time.Year.now().getValue() + "-" +
                    UUID.randomUUID().toString().substring(0, 8).toUpperCase();
            try (PreparedStatement psIns = con.prepareStatement(insertSql)) {
                psIns.setInt(1, studentId);
                psIns.setInt(2, courseId);
                psIns.setString(3, code);
                psIns.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Certificate> findByStudent(int studentId) {
        List<Certificate> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE cert.student_id = ? ORDER BY cert.issued_at DESC";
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

    public Certificate findById(int certId) {
        String sql = BASE_SELECT + "WHERE cert.id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, certId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public int countAll() {
        String sql = "SELECT COUNT(*) FROM certificates";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
