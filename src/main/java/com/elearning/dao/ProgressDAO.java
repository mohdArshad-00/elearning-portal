package com.elearning.dao;

import com.elearning.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ProgressDAO {

    public void markLectureStatus(int studentId, int lectureId, boolean completed) {
        if (completed) {
            String sql = "INSERT INTO lecture_progress (student_id, lecture_id, completed) VALUES (?, ?, TRUE) " +
                         "ON DUPLICATE KEY UPDATE completed = TRUE, completed_at = NOW()";
            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, studentId);
                ps.setInt(2, lectureId);
                ps.executeUpdate();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        } else {
            String sql = "DELETE FROM lecture_progress WHERE student_id = ? AND lecture_id = ?";
            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, studentId);
                ps.setInt(2, lectureId);
                ps.executeUpdate();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public int calculateCourseProgressPercent(int studentId, int courseId) {
        String totalSql = "SELECT COUNT(*) FROM lectures WHERE course_id = ?";
        String doneSql = "SELECT COUNT(*) FROM lecture_progress lp " +
                         "JOIN lectures l ON lp.lecture_id = l.id " +
                         "WHERE lp.student_id = ? AND l.course_id = ? AND lp.completed = TRUE";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement psTotal = con.prepareStatement(totalSql);
             PreparedStatement psDone = con.prepareStatement(doneSql)) {
            psTotal.setInt(1, courseId);
            int total = 0;
            try (ResultSet rs = psTotal.executeQuery()) {
                if (rs.next()) total = rs.getInt(1);
            }
            if (total == 0) return 0;

            psDone.setInt(1, studentId);
            psDone.setInt(2, courseId);
            int done = 0;
            try (ResultSet rs = psDone.executeQuery()) {
                if (rs.next()) done = rs.getInt(1);
            }
            return (int) Math.round((done * 100.0) / total);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }
}
