package com.chungcu.servlet.admin;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.BlockDAO;
import com.chungcu.dao.ResidentDAO;
import com.chungcu.dao.UserDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.Block;
import com.chungcu.model.Resident;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "ApartmentServlet", urlPatterns = {"/admin/apartments"})
public class ApartmentServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final BlockDAO blockDAO = new BlockDAO();
    private final UserDAO userDAO = new UserDAO();
    private final ResidentDAO residentDAO = new ResidentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Apartment> apartments = apartmentDAO.findAll();
            List<Block> blocks = blockDAO.findAll();
            // Chủ căn hộ (OWNER) và người đại diện thuê (TENANT_REP)
            List<User> owners = userDAO.findByRoleCode("OWNER");
            List<User> tenants = userDAO.findByRoleCode("TENANT_REP");
            request.setAttribute("apartments", apartments);
            request.setAttribute("blocks", blocks);
            request.setAttribute("owners", owners);
            request.setAttribute("tenants", tenants);
            request.getRequestDispatcher("/WEB-INF/jsp/admin/apartments.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin/apartments.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            doAdd(request, response);
        } else if ("edit".equals(action)) {
            doEdit(request, response);
        } else if ("delete".equals(action)) {
            doDeleteApartment(request, response);
        } else if ("addResident".equals(action)) {
            doAddResident(request, response);
        } else if ("editResident".equals(action)) {
            doEditResident(request, response);
        } else if ("deleteResident".equals(action)) {
            doDeleteResident(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/apartments");
        }
    }

    private void doAdd(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String blockIdStr = request.getParameter("blockId");
        String floorStr = request.getParameter("floor");
        String number = request.getParameter("number");
        String areaStr = request.getParameter("area");
        String ownerIdStr = request.getParameter("ownerId");
        String tenantIdStr = request.getParameter("tenantRepId");
        String rentedStr = request.getParameter("isRented");

        if (blockIdStr == null || floorStr == null || number == null || number.trim().isEmpty() || areaStr == null) {
            request.setAttribute("error", "Thiếu thông tin bắt buộc.");
            doGet(request, response);
            return;
        }
        try {
            Block block = blockDAO.findById(Integer.parseInt(blockIdStr));
            if (block == null) {
                request.setAttribute("error", "Tòa nhà không hợp lệ.");
                doGet(request, response);
                return;
            }
            Apartment a = new Apartment();
            a.setBlock(block);
            a.setFloor(Integer.parseInt(floorStr));
            a.setNumber(number.trim());
            a.setArea(new BigDecimal(areaStr));
            if (ownerIdStr != null && !ownerIdStr.isEmpty()) {
                a.setOwner(userDAO.findById(Integer.parseInt(ownerIdStr)));
            }
            if (tenantIdStr != null && !tenantIdStr.isEmpty()) {
                a.setTenantRep(userDAO.findById(Integer.parseInt(tenantIdStr)));
            }
            a.setRented("1".equals(rentedStr) || "true".equals(rentedStr));
            if (apartmentDAO.insert(a)) {
                response.sendRedirect(request.getContextPath() + "/admin/apartments?msg=added");
            } else {
                request.setAttribute("error", "Không thể thêm căn hộ.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doEdit(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String idStr = request.getParameter("id");
        String blockIdStr = request.getParameter("blockId");
        String floorStr = request.getParameter("floor");
        String number = request.getParameter("number");
        String areaStr = request.getParameter("area");
        String ownerIdStr = request.getParameter("ownerId");
        String tenantIdStr = request.getParameter("tenantRepId");
        String rentedStr = request.getParameter("isRented");

        if (idStr == null || blockIdStr == null || floorStr == null || number == null || number.trim().isEmpty() || areaStr == null) {
            request.setAttribute("error", "Thiếu thông tin bắt buộc.");
            doGet(request, response);
            return;
        }
        try {
            Apartment a = apartmentDAO.findById(Integer.parseInt(idStr));
            if (a == null) {
                request.setAttribute("error", "Căn hộ không tồn tại.");
                doGet(request, response);
                return;
            }
            Block block = blockDAO.findById(Integer.parseInt(blockIdStr));
            if (block == null) {
                request.setAttribute("error", "Tòa nhà không hợp lệ.");
                doGet(request, response);
                return;
            }
            a.setBlock(block);
            a.setFloor(Integer.parseInt(floorStr));
            a.setNumber(number.trim());
            a.setArea(new BigDecimal(areaStr));
            a.setOwner(ownerIdStr != null && !ownerIdStr.isEmpty() ? userDAO.findById(Integer.parseInt(ownerIdStr)) : null);
            a.setTenantRep(tenantIdStr != null && !tenantIdStr.isEmpty() ? userDAO.findById(Integer.parseInt(tenantIdStr)) : null);
            a.setRented("1".equals(rentedStr) || "true".equals(rentedStr));
            if (apartmentDAO.update(a)) {
                response.sendRedirect(request.getContextPath() + "/admin/apartments?msg=updated");
            } else {
                request.setAttribute("error", "Không thể cập nhật căn hộ.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doDeleteApartment(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/admin/apartments");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (apartmentDAO.delete(id)) {
                response.sendRedirect(request.getContextPath() + "/admin/apartments?msg=deleted");
            } else {
                request.setAttribute("error", "Không thể xóa căn hộ (ó thể đã bị xóa trước đó).");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            String errMsg = e.getMessage();
            if (errMsg != null && (errMsg.contains("REFERENCE") || errMsg.contains("FK_") || errMsg.contains("FOREIGN KEY"))) {
                errMsg = "Không thể xóa: căn hộ này còn dữ liệu liên kết (hóa đơn, cư dân,...).";
            } else {
                errMsg = "Lỗi xóa: " + errMsg;
            }
            request.setAttribute("error", errMsg);
            doGet(request, response);
        }
    }

    private void doAddResident(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String aptIdStr = request.getParameter("apartmentId");
        String fullName = request.getParameter("resFullName");
        String relationship = request.getParameter("resRelationship");
        String idCard = request.getParameter("resIdCard");
        String phone = request.getParameter("resPhone");
        if (aptIdStr == null || fullName == null || fullName.trim().isEmpty()) {
            request.setAttribute("error", "Thiếu thông tin bắt buộc.");
            doGet(request, response);
            return;
        }
        try {
            int aptId = Integer.parseInt(aptIdStr);
            // Validate SĐT không trùng
            if (phone != null && !phone.trim().isEmpty() && residentDAO.existsByPhone(phone.trim(), 0)) {
                request.setAttribute("error", "Số điện thoại đã được sử dụng bởi cư dân khác.");
                doGet(request, response);
                return;
            }
            Resident r = new Resident();
            r.setApartmentId(aptId);
            r.setFullName(fullName.trim());
            r.setRelationship(relationship != null ? relationship.trim() : "");
            r.setIdCard(idCard != null ? idCard.trim() : "");
            r.setPhone(phone != null ? phone.trim() : "");
            residentDAO.insert(r);
            response.sendRedirect(request.getContextPath() + "/admin/apartments?msg=resAdded&openApt=" + aptId);
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi thêm thành viên: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doEditResident(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String resIdStr = request.getParameter("residentId");
        String aptIdStr = request.getParameter("apartmentId");
        String fullName = request.getParameter("resFullName");
        String relationship = request.getParameter("resRelationship");
        String idCard = request.getParameter("resIdCard");
        String phone = request.getParameter("resPhone");
        if (resIdStr == null || aptIdStr == null || fullName == null || fullName.trim().isEmpty()) {
            request.setAttribute("error", "Thiếu thông tin.");
            doGet(request, response);
            return;
        }
        try {
            int aptId = Integer.parseInt(aptIdStr);
            int resId  = Integer.parseInt(resIdStr);
            // Validate SĐT không trùng với cư dân khác
            if (phone != null && !phone.trim().isEmpty() && residentDAO.existsByPhone(phone.trim(), resId)) {
                request.setAttribute("error", "Số điện thoại đã được sử dụng bởi cư dân khác.");
                doGet(request, response);
                return;
            }
            Resident r = new Resident();
            r.setId(resId);
            r.setApartmentId(aptId);
            r.setFullName(fullName.trim());
            r.setRelationship(relationship != null ? relationship.trim() : "");
            r.setIdCard(idCard != null ? idCard.trim() : "");
            r.setPhone(phone != null ? phone.trim() : "");
            residentDAO.update(r);
            response.sendRedirect(request.getContextPath() + "/admin/apartments?msg=resUpdated&openApt=" + aptId);
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi sửa thành viên: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doDeleteResident(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String resIdStr = request.getParameter("residentId");
        String aptIdStr = request.getParameter("apartmentId");
        if (resIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/admin/apartments");
            return;
        }
        try {
            int aptId = aptIdStr != null ? Integer.parseInt(aptIdStr) : 0;
            residentDAO.delete(Integer.parseInt(resIdStr));
            response.sendRedirect(request.getContextPath() + "/admin/apartments?msg=resDeleted&openApt=" + aptId);
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi xóa thành viên: " + e.getMessage());
            doGet(request, response);
        }
    }
}
