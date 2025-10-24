package dao.admin;

import model.admin.OldDevice;
import util.DatabaseConnection;

import java.sql.*;
import java.util.*;
import java.math.BigDecimal;

public class OldDeviceDAO {

    public List<OldDevice> findAll() {
        List<OldDevice> list = new ArrayList<>();
        String sql = "SELECT * FROM thumuacu ORDER BY MaTMC DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                OldDevice o = new OldDevice(
                    rs.getInt("MaTMC"),
                    rs.getInt("MaND"),
                    rs.getString("TenMay"),
                    rs.getString("HangSX"),
                    rs.getString("TinhTrang"),
                    rs.getBigDecimal("GiaDeXuat"),
                    rs.getBigDecimal("GiaThoaThuan"),
                    rs.getString("TrangThai"),
                    rs.getString("HinhAnh"),  // Mới
                    rs.getTimestamp("NgayTao"),  // Mới
                    rs.getTimestamp("NgayCapNhat"),  // Mới
                    rs.getString("MoTaChiTiet"),  // Mới
                    rs.getString("SanPhamLienQuan"),  // Mới
                    rs.getString("DiaChi")  // Mới
                );
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public OldDevice findById(int id) {
        String sql = "SELECT * FROM thumuacu WHERE MaTMC = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new OldDevice(
                        rs.getInt("MaTMC"),
                        rs.getInt("MaND"),
                        rs.getString("TenMay"),
                        rs.getString("HangSX"),
                        rs.getString("TinhTrang"),
                        rs.getBigDecimal("GiaDeXuat"),
                        rs.getBigDecimal("GiaThoaThuan"),
                        rs.getString("TrangThai"),
                        rs.getString("HinhAnh"),  // Mới
                        rs.getTimestamp("NgayTao"),  // Mới
                        rs.getTimestamp("NgayCapNhat"),  // Mới
                        rs.getString("MoTaChiTiet"),  // Mới
                        rs.getString("SanPhamLienQuan"),  // Mới
                        rs.getString("DiaChi")  // Mới
                    );
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(OldDevice o) {
        String sql = "INSERT INTO thumuacu (MaND, TenMay, HangSX, TinhTrang, GiaDeXuat, GiaThoaThuan, TrangThai, HinhAnh, MoTaChiTiet, SanPhamLienQuan, DiaChi) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        // Lưu ý: NgayTao và NgayCapNhat dùng default DB, nên không insert
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, o.getMaND());
            ps.setString(2, o.getTenMay());
            ps.setString(3, o.getHangSX());
            ps.setString(4, o.getTinhTrang());
            ps.setBigDecimal(5, o.getGiaDeXuat());
            ps.setBigDecimal(6, o.getGiaThoaThuan());
            ps.setString(7, o.getTrangThai());
            ps.setString(8, o.getHinhAnh());  // Mới
            ps.setString(9, o.getMoTaChiTiet());  // Mới
            ps.setString(10, o.getSanPhamLienQuan());  // Mới
            ps.setString(11, o.getDiaChi());  // Mới
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean update(OldDevice o) {
        String sql = "UPDATE thumuacu SET MaND=?, TenMay=?, HangSX=?, TinhTrang=?, GiaDeXuat=?, GiaThoaThuan=?, TrangThai=?, HinhAnh=?, MoTaChiTiet=?, SanPhamLienQuan=?, DiaChi=? WHERE MaTMC=?";
        // Lưu ý: NgayCapNhat dùng default DB, nên không update thủ công
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, o.getMaND());
            ps.setString(2, o.getTenMay());
            ps.setString(3, o.getHangSX());
            ps.setString(4, o.getTinhTrang());
            ps.setBigDecimal(5, o.getGiaDeXuat());
            ps.setBigDecimal(6, o.getGiaThoaThuan());
            ps.setString(7, o.getTrangThai());
            ps.setString(8, o.getHinhAnh());  // Mới
            ps.setString(9, o.getMoTaChiTiet());  // Mới
            ps.setString(10, o.getSanPhamLienQuan());  // Mới
            ps.setString(11, o.getDiaChi());  // Mới
            ps.setInt(12, o.getMaTMC());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM thumuacu WHERE MaTMC = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}