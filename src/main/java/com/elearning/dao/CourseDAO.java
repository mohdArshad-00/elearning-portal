package com.elearning.dao;

import com.elearning.model.Course;
import com.elearning.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO {

    private static final String BASE_SELECT =
            "SELECT co.*, cat.name AS category_name, u.full_name AS instructor_name, " +
            "(SELECT COUNT(*) FROM lectures l WHERE l.course_id = co.id) AS lecture_count, " +
            "(SELECT COUNT(*) FROM enrollments e WHERE e.course_id = co.id) AS enrolled_count " +
            "FROM courses co " +
            "JOIN categories cat ON co.category_id = cat.id " +
            "JOIN users u ON co.instructor_id = u.id ";

    private Course mapRow(ResultSet rs) throws SQLException {
        Course c = new Course();
        c.setId(rs.getInt("id"));
        c.setTitle(rs.getString("title"));
        c.setDescription(rs.getString("description"));
        c.setCategoryId(rs.getInt("category_id"));
        c.setCategoryName(rs.getString("category_name"));
        c.setInstructorId(rs.getInt("instructor_id"));
        c.setInstructorName(rs.getString("instructor_name"));
        c.setLevel(rs.getString("level"));
        c.setDurationHours(rs.getInt("duration_hours"));
        c.setThumbnailUrl(rs.getString("thumbnail_url"));
        c.setPublished(rs.getBoolean("published"));
        c.setCreatedAt(rs.getTimestamp("created_at"));
        c.setLectureCount(rs.getInt("lecture_count"));
        c.setEnrolledCount(rs.getInt("enrolled_count"));
        return c;
    }

    public List<Course> findPublished(String keyword, Integer categoryId, String level) {
        List<Course> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(BASE_SELECT + "WHERE co.published = TRUE ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (co.title LIKE ? OR co.description LIKE ?) ");
            String kw = "%" + keyword.trim() + "%";
            params.add(kw);
            params.add(kw);
        }
        if (categoryId != null && categoryId > 0) {
            sql.append("AND co.category_id = ? ");
            params.add(categoryId);
        }
        if (level != null && !level.trim().isEmpty()) {
            sql.append("AND co.level = ? ");
            params.add(level.trim());
        }
        sql.append("ORDER BY co.created_at DESC");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Course> findFeatured(int limit) {
        List<Course> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE co.published = TRUE ORDER BY enrolled_count DESC, co.created_at DESC LIMIT ?";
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

    public List<Course> findAll() {
        List<Course> list = new ArrayList<>();
        String sql = BASE_SELECT + "ORDER BY co.created_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Course> findByInstructor(int instructorId) {
        List<Course> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE co.instructor_id = ? ORDER BY co.created_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, instructorId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Course findById(int id) {
        String sql = BASE_SELECT + "WHERE co.id = ?";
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

    public boolean create(Course course) {
        String sql = "INSERT INTO courses (title, description, category_id, instructor_id, level, duration_hours, thumbnail_url, published) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, course.getTitle());
            ps.setString(2, course.getDescription());
            ps.setInt(3, course.getCategoryId());
            ps.setInt(4, course.getInstructorId());
            ps.setString(5, course.getLevel());
            ps.setInt(6, course.getDurationHours());
            ps.setString(7, course.getThumbnailUrl());
            ps.setBoolean(8, course.isPublished());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Course course) {
        String sql = "UPDATE courses SET title = ?, description = ?, category_id = ?, level = ?, " +
                     "duration_hours = ?, thumbnail_url = ?, published = ? WHERE id = ? AND instructor_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, course.getTitle());
            ps.setString(2, course.getDescription());
            ps.setInt(3, course.getCategoryId());
            ps.setString(4, course.getLevel());
            ps.setInt(5, course.getDurationHours());
            ps.setString(6, course.getThumbnailUrl());
            ps.setBoolean(7, course.isPublished());
            ps.setInt(8, course.getId());
            ps.setInt(9, course.getInstructorId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean togglePublished(int courseId) {
        String sql = "UPDATE courses SET published = NOT published WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, courseId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int courseId) {
        String sql = "DELETE FROM courses WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, courseId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int countAll() {
        String sql = "SELECT COUNT(*) FROM courses";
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
