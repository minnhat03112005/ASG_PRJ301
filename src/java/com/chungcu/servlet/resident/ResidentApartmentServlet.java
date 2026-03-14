package com.chungcu.servlet.resident;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.ResidentDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.Resident;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "ResidentApartmentServlet", urlPatterns = {"/resident/apartments"})
public class ResidentApartmentServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final ResidentDAO residentDAO = new ResidentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        try {
            List<Apartment> apartments = apartmentDAO.findByOwnerOrTenantRep(u.getId());
            for (Apartment a : apartments) {
                a.setResidents(residentDAO.findByApartmentId(a.getId()));
            }
            request.setAttribute("apartments", apartments);
            request.getRequestDispatcher("/WEB-INF/jsp/resident/apartments.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/resident/apartments.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if ("editApartment".equals(action)) {
            handleEditApartment(request, response, u);
            return;
        }
        if ("addResident".equals(action)) {
            handleAddResident(request, response, u);
            return;
        }
        if ("editResident".equals(action)) {
            handleEditResident(request, response, u);
            return;
        }
        response.sendRedirect(request.getContextPath() + "/resident/apartments");
    }

    private void handleEditApartment(HttpServletRequest request, HttpServletResponse response, User u)
            throws ServletException, IOException {
        String aptIdStr = request.getParameter("apartmentId");
        String number = request.getParameter("roomNumber");
        String areaStr = request.getParameter("area");
        if (aptIdStr == null || number == null || number.trim().isEmpty() || areaStr == null || areaStr.trim().isEmpty()) {
            request.setAttribute("error", "Thông tin căn hộ không đủ. Vui lòng kiểm tra lại.");
            doGet(request, response);
            return;
        }
        try {
            int aptId = Integer.parseInt(aptIdStr.trim());
            Apartment apt = apartmentDAO.findById(aptId);
            if (apt == null) {
                request.setAttribute("error", "Căn hộ không tồn tại.");
                doGet(request, response);
                return;
            }
            if (!canAccessApartment(apt, u.getId())) {
                request.setAttribute("error", "Bạn không có quyền chỉnh sửa căn hộ này.");
                doGet(request, response);
                return;
            }
            String trimmedNumber = number.trim();
            if (apartmentDAO.existsByNumberExcludeId(trimmedNumber, aptId)) {
                request.setAttribute("error", "Số phòng đã được sử dụng bởi căn hộ khác.");
                doGet(request, response);
                return;
            }
            BigDecimal area;
            try {
                area = new BigDecimal(areaStr.trim());
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Diện tích không hợp lệ.");
                doGet(request, response);
                return;
            }
            if (area.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "Diện tích phải lớn hơn 0.");
                doGet(request, response);
                return;
            }
            Integer ownerId = apt.getOwner() != null ? apt.getOwner().getId() : null;
            Integer tenantId = apt.getTenantRep() != null ? apt.getTenantRep().getId() : null;
            apartmentDAO.updateDirect(aptId, trimmedNumber, area, ownerId, tenantId, apt.isRented());
            response.sendRedirect(request.getContextPath() + "/resident/apartments?msg=aptUpdated");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Dữ liệu không hợp lệ.");
            doGet(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi cập nhật căn hộ: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void handleAddResident(HttpServletRequest request, HttpServletResponse response, User u)
            throws ServletException, IOException {
        String aptIdStr = request.getParameter("apartmentId");
        String fullName = request.getParameter("resFullName");
        String relationship = request.getParameter("resRelationship");
        String idCard = request.getParameter("resIdCard");
        String phone = request.getParameter("resPhone");
        if (aptIdStr == null || fullName == null || fullName.trim().isEmpty()) {
            request.setAttribute("error", "Thông tin thành viên không đủ. Vui lòng kiểm tra lại.");
            doGet(request, response);
            return;
        }
        try {
            int aptId = Integer.parseInt(aptIdStr.trim());
            Apartment apt = apartmentDAO.findById(aptId);
            if (apt == null) {
                request.setAttribute("error", "Căn hộ không tồn tại.");
                doGet(request, response);
                return;
            }
            if (!canAccessApartment(apt, u.getId())) {
                request.setAttribute("error", "Bạn không có quyền thêm thành viên cho căn hộ này.");
                doGet(request, response);
                return;
            }
            String trimmedPhone = phone != null ? phone.trim() : "";
            if (!trimmedPhone.isEmpty() && residentDAO.existsByPhone(trimmedPhone, 0)) {
                request.setAttribute("error", "Số điện thoại đã được sử dụng bởi cư dân khác.");
                doGet(request, response);
                return;
            }
            Resident r = new Resident();
            r.setApartmentId(aptId);
            r.setFullName(fullName.trim());
            r.setRelationship(relationship != null ? relationship.trim() : "");
            r.setIdCard(idCard != null ? idCard.trim() : "");
            r.setPhone(trimmedPhone);
            residentDAO.insert(r);
            response.sendRedirect(request.getContextPath() + "/resident/apartments?msg=resAdded");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Dữ liệu không hợp lệ.");
            doGet(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi thêm thành viên: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void handleEditResident(HttpServletRequest request, HttpServletResponse response, User u)
            throws ServletException, IOException {
        String resIdStr = request.getParameter("residentId");
        String aptIdStr = request.getParameter("apartmentId");
        String fullName = request.getParameter("resFullName");
        String relationship = request.getParameter("resRelationship");
        String idCard = request.getParameter("resIdCard");
        String phone = request.getParameter("resPhone");
        if (resIdStr == null || aptIdStr == null || fullName == null || fullName.trim().isEmpty()) {
            request.setAttribute("error", "Thông tin thành viên không đủ. Vui lòng kiểm tra lại.");
            doGet(request, response);
            return;
        }
        try {
            int aptId = Integer.parseInt(aptIdStr.trim());
            int resId = Integer.parseInt(resIdStr.trim());
            Apartment apt = apartmentDAO.findById(aptId);
            if (apt == null) {
                request.setAttribute("error", "Căn hộ không tồn tại.");
                doGet(request, response);
                return;
            }
            if (!canAccessApartment(apt, u.getId())) {
                request.setAttribute("error", "Bạn không có quyền chỉnh sửa thành viên này.");
                doGet(request, response);
                return;
            }
            if (!residentBelongsToApartment(aptId, resId)) {
                request.setAttribute("error", "Thành viên không thuộc căn hộ này.");
                doGet(request, response);
                return;
            }
            String trimmedPhone = phone != null ? phone.trim() : "";
            if (!trimmedPhone.isEmpty() && residentDAO.existsByPhone(trimmedPhone, resId)) {
                request.setAttribute("error", "Số điện thoại đã được sử dụng bởi thành viên khác.");
                doGet(request, response);
                return;
            }
            Resident r = new Resident();
            r.setId(resId);
            r.setApartmentId(aptId);
            r.setFullName(fullName.trim());
            r.setRelationship(relationship != null ? relationship.trim() : "");
            r.setIdCard(idCard != null ? idCard.trim() : "");
            r.setPhone(trimmedPhone);
            residentDAO.update(r);
            response.sendRedirect(request.getContextPath() + "/resident/apartments?msg=resUpdated");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Dữ liệu không hợp lệ.");
            doGet(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi cập nhật thành viên: " + e.getMessage());
            doGet(request, response);
        }
    }

    private boolean canAccessApartment(Apartment apt, int userId) {
        if (apt == null) return false;
        if (apt.getOwner() != null && apt.getOwner().getId() == userId) return true;
        return apt.getTenantRep() != null && apt.getTenantRep().getId() == userId;
    }

    private boolean residentBelongsToApartment(int apartmentId, int residentId) throws SQLException {
        List<Resident> residents = residentDAO.findByApartmentId(apartmentId);
        if (residents == null) return false;
        for (Resident r : residents) {
            if (r.getId() == residentId) return true;
        }
        return false;
    }
}