package com.chungcu.servlet.resident;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.MoveTimeSlotDAO;
import com.chungcu.dao.RequestDAO;
import com.chungcu.dao.RequestTypeDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.Request;
import com.chungcu.model.RequestType;
import com.chungcu.model.User;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ResidentRequestServlet", urlPatterns = {"/resident/requests"})
public class ResidentRequestServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final RequestDAO requestDAO = new RequestDAO();
    private final RequestTypeDAO requestTypeDAO = new RequestTypeDAO();
    private final MoveTimeSlotDAO moveTimeSlotDAO = new MoveTimeSlotDAO();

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
            // Lấy căn hộ mà user là chủ hộ hoặc người thuê
            List<Apartment> apartments = apartmentDAO.findByOwnerOrTenantRep(u.getId());
            List<Request> allRequests = new ArrayList<>();
            for (Apartment a : apartments) {
                allRequests.addAll(requestDAO.findByApartmentId(a.getId()));
            }
            List<RequestType> types = requestTypeDAO.findAll();
            List<com.chungcu.model.MoveTimeSlot> slots = moveTimeSlotDAO.findAll();
            request.setAttribute("apartments", apartments);
            request.setAttribute("requests", allRequests);
            request.setAttribute("requestTypes", types);
            request.setAttribute("moveSlots", slots);
            request.getRequestDispatcher("/WEB-INF/jsp/resident/requests.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/resident/requests.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            doAdd(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/resident/requests");
        }
    }

    private void doAdd(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String apartmentIdStr = request.getParameter("apartmentId");
        String requestTypeIdStr = request.getParameter("requestTypeId");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String moveSlotIdStr = request.getParameter("moveSlotId");
        String plannedDateStr = request.getParameter("plannedDate");
        if (apartmentIdStr == null || requestTypeIdStr == null || title == null || title.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng chọn căn hộ, loại yêu cầu và nhập tiêu đề.");
            doGet(request, response);
            return;
        }
        try {
            int apartmentId = Integer.parseInt(apartmentIdStr);
            int requestTypeId = Integer.parseInt(requestTypeIdStr);
            Apartment a = apartmentDAO.findById(apartmentId);
            if (a == null) {
                request.setAttribute("error", "Căn hộ không hợp lệ.");
                doGet(request, response);
                return;
            }
            // Kiểm tra user có phải chủ hộ hoặc người thuê của căn hộ này không
            boolean isOwner = (a.getOwner() != null && a.getOwner().getId() == u.getId());
            boolean isTenant = (a.getTenantRep() != null && a.getTenantRep().getId() == u.getId());
            if (!isOwner && !isTenant) {
                request.setAttribute("error", "Bạn chỉ có thể tạo yêu cầu cho căn hộ của bạn.");
                doGet(request, response);
                return;
            }
            Request r = new Request();
            r.setApartment(a);
            r.setCreatedBy(u);
            r.setRequestType(requestTypeDAO.findById(requestTypeId));
            r.setTitle(title.trim());
            r.setDescription(description != null ? description.trim() : null);
            if (moveSlotIdStr != null && !moveSlotIdStr.isEmpty()) {
                int moveSlotId = Integer.parseInt(moveSlotIdStr);
                r.setMoveSlot(moveTimeSlotDAO.findById(moveSlotId));
            }
            if (plannedDateStr != null && !plannedDateStr.isEmpty()) {
                r.setPlannedDate(java.sql.Date.valueOf(plannedDateStr));
            }
            r.setStatus("Mới tạo");
            if (requestDAO.insert(r)) {
                response.sendRedirect(request.getContextPath() + "/resident/requests?msg=added");
            } else {
                request.setAttribute("error", "Không thể tạo yêu cầu.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }
}
