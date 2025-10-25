package model.admin;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class OldDevice {
    private int maTMC;
    private int maND;
    private String tenMay;
    private String hangSX;
    private String tinhTrang;
    private BigDecimal giaDeXuat;
    private BigDecimal giaThoaThuan;
    private String trangThai;
    // Các trường mới từ SQL
    private String hinhAnh;
    private Timestamp ngayTao;
    private Timestamp ngayCapNhat;
    private String moTaChiTiet;
    private String sanPhamLienQuan;
    private String diaChi;

    public OldDevice() {}

    public OldDevice(int maTMC, int maND, String tenMay, String hangSX, String tinhTrang,
                     BigDecimal giaDeXuat, BigDecimal giaThoaThuan, String trangThai,
                     String hinhAnh, Timestamp ngayTao, Timestamp ngayCapNhat, String moTaChiTiet,
                     String sanPhamLienQuan, String diaChi) {
        this.maTMC = maTMC;
        this.maND = maND;
        this.tenMay = tenMay;
        this.hangSX = hangSX;
        this.tinhTrang = tinhTrang;
        this.giaDeXuat = giaDeXuat;
        this.giaThoaThuan = giaThoaThuan;
        this.trangThai = trangThai;
        this.hinhAnh = hinhAnh;
        this.ngayTao = ngayTao;
        this.ngayCapNhat = ngayCapNhat;
        this.moTaChiTiet = moTaChiTiet;
        this.sanPhamLienQuan = sanPhamLienQuan;
        this.diaChi = diaChi;
    }

    // Getter/Setter cũ giữ nguyên...
    public int getMaTMC() { return maTMC; }
    public void setMaTMC(int maTMC) { this.maTMC = maTMC; }

    public int getMaND() { return maND; }
    public void setMaND(int maND) { this.maND = maND; }

    public String getTenMay() { return tenMay; }
    public void setTenMay(String tenMay) { this.tenMay = tenMay; }

    public String getHangSX() { return hangSX; }
    public void setHangSX(String hangSX) { this.hangSX = hangSX; }

    public String getTinhTrang() { return tinhTrang; }
    public void setTinhTrang(String tinhTrang) { this.tinhTrang = tinhTrang; }

    public BigDecimal getGiaDeXuat() { return giaDeXuat; }
    public void setGiaDeXuat(BigDecimal giaDeXuat) { this.giaDeXuat = giaDeXuat; }

    public BigDecimal getGiaThoaThuan() { return giaThoaThuan; }
    public void setGiaThoaThuan(BigDecimal giaThoaThuan) { this.giaThoaThuan = giaThoaThuan; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    // Getter/Setter mới
    public String getHinhAnh() { return hinhAnh; }
    public void setHinhAnh(String hinhAnh) { this.hinhAnh = hinhAnh; }

    public Timestamp getNgayTao() { return ngayTao; }
    public void setNgayTao(Timestamp ngayTao) { this.ngayTao = ngayTao; }

    public Timestamp getNgayCapNhat() { return ngayCapNhat; }
    public void setNgayCapNhat(Timestamp ngayCapNhat) { this.ngayCapNhat = ngayCapNhat; }

    public String getMoTaChiTiet() { return moTaChiTiet; }
    public void setMoTaChiTiet(String moTaChiTiet) { this.moTaChiTiet = moTaChiTiet; }

    public String getSanPhamLienQuan() { return sanPhamLienQuan; }
    public void setSanPhamLienQuan(String sanPhamLienQuan) { this.sanPhamLienQuan = sanPhamLienQuan; }

    public String getDiaChi() { return diaChi; }
    public void setDiaChi(String diaChi) { this.diaChi = diaChi; }
}
