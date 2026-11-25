package com.elearning.dao;

import com.elearning.model.Lecture;
import com.elearning.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LectureDAO {

    private Lecture mapRow(ResultSet rs) throws SQLException {
        Lecture l = new Lecture();
        l.setId(rs.getInt("id"));
        l.setCourseId(rs.getInt("course_id"));
        l.setTitle(rs.getString("title"));
        l.setContent(rs.getString("content"));
        l.setVideoUrl(rs.getString("video_url"));
        l.setDurationMinutes(rs.getInt("duration_minutes"));
        l.setOrderIndex(rs.getInt("order_index"));
        return l;
    }

    public List<Lecture> findByCourseId(int courseId) {
        List<Lecture> list = new ArrayList<>();
        String sql = "SELECT * FROM lectures WHERE course_id = ? ORDER BY order_index ASC, id ASC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, courseId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Lecture> findByCourseWithProgress(int courseId, int studentId) {
        List<Lecture> list = new ArrayList<>();
        String sql = "SELECT l.*, CASE WHEN lp.completed = TRUE THEN TRUE ELSE FALSE END AS is_done " +
                     "FROM lectures l LEFT JOIN lecture_progress lp " +
                     "ON l.id = lp.lecture_id AND lp.student_id = ? " +
                     "WHERE l.course_id = ? ORDER BY l.order_index ASC, l.id ASC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setInt(2, courseId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Lecture l = mapRow(rs);
                    l.setCompleted(rs.getBoolean("is_done"));
                    list.add(l);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Lecture findById(int id) {
        String sql = "SELECT * FROM lectures WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean create(Lecture lecture) {
        String sql = "INSERT INTO lectures (course_id, title, content, video_url, duration_minutes, order_index) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, lecture.getCourseId());
            ps.setString(2, lecture.getTitle());
            ps.setString(3, lecture.getContent());
            ps.setString(4, lecture.getVideoUrl());
            ps.setInt(5, lecture.getDurationMinutes());
            ps.setInt(6, lecture.getOrderIndex());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Lecture lecture) {
        String sql = "UPDATE lectures SET title = ?, content = ?, video_url = ?, duration_minutes = ?, order_index = ? " +
                     "WHERE id = ? AND course_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, lecture.getTitle());
            ps.setString(2, lecture.getContent());
            ps.setString(3, lecture.getVideoUrl());
            ps.setInt(4, lecture.getDurationMinutes());
            ps.setInt(5, lecture.getOrderIndex());
            ps.setInt(6, lecture.getId());
            ps.setInt(7, lecture.getCourseId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM lectures WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
