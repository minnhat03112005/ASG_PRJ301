package com.chungcu.servlet.resident;

import com.chungcu.model.*;
import com.chungcu.dao.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ResidentHomeServlet", urlPatterns = {"/resident/homepage"})
public class ResidentHomeServlet extends HttpServlet {

    // Đã khai báo thêm ApartmentDAO cho khớp với code gốc của bạn
    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final MonthlyBillDAO billDAO = new MonthlyBillDAO();
    private final RequestDAO requestDAO = new RequestDAO();
    private final AnnouncementDAO announcementDAO = new AnnouncementDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int userId = currentUser.getId();

            // ==========================================
            // 1. LẤY DANH SÁCH CĂN HỘ CỦA USER
            // ==========================================
            List<Apartment> myApartments = apartmentDAO.findByOwnerOrTenantRep(userId);
            List<MonthlyBill> allBills = new ArrayList<>();
            List<Request> allRequests = new ArrayList<>();

            // Lấy tất cả Hóa Đơn và Yêu Cầu thuộc về (các) căn hộ của user này
            if (myApartments != null) {
                for (Apartment a : myApartments) {
                    allBills.addAll(billDAO.findByApartmentId(a.getId()));
                    // Lưu ý: Nếu RequestDAO của bạn lấy theo User ID thì dùng requestDAO.findByUserId(userId)
                    // Ở đây mình giả sử Request cũng lấy theo Apartment ID cho đồng bộ.
                    // Nếu lỗi gạch đỏ ở đây, bạn báo mình biết tên hàm bên ResidentRequestServlet nhé!
                    allRequests.addAll(requestDAO.findByApartmentId(a.getId())); 
                }
            }

           // ==========================================
            // 2. TÍNH TOÁN HÓA ĐƠN (NỢ PHÍ)
            // ==========================================
            int unpaidCount = 0;
            long unpaidTotal = 0;

            if (allBills != null) {
                for (MonthlyBill b : allBills) {
                    String st = b.getStatus();
                    boolean isPaid = st != null && (st.startsWith("Da") || st.startsWith("Đã") || st.equalsIgnoreCase("Paid"));
                    if (!isPaid) {
                        unpaidCount++;
                        
                        // SỬA DÒNG NÀY: Thêm .longValue() để chuyển BigDecimal sang long
                        unpaidTotal += b.getTotal().longValue(); 
                    }
                }
            }
            request.setAttribute("unpaidCount", unpaidCount);
            request.setAttribute("unpaidTotal", unpaidTotal);

            // ==========================================
            // 3. TÍNH TOÁN YÊU CẦU ĐANG XỬ LÝ & MỚI NHẤT
            // ==========================================
            int processingRequests = 0;
            List<Request> recentRequests = new ArrayList<>();

            if (allRequests != null) {
                int count = 0;
                for (Request r : allRequests) {
                    if (!"Hoàn thành".equals(r.getStatus())) {
                        processingRequests++;
                    }
                    if (count < 3) {
                        recentRequests.add(r);
                        count++;
                    }
                }
            }
            request.setAttribute("processingRequests", processingRequests);
            request.setAttribute("recentRequests", recentRequests);

            // ==========================================
            // 4. LẤY THÔNG BÁO MỚI NHẤT
            // ==========================================
            List<Announcement> allAnnouncements = announcementDAO.getAll();
            List<Announcement> recentAnnouncements = new ArrayList<>();
            
            if (allAnnouncements != null) {
                int count = 0;
                for (Announcement a : allAnnouncements) {
                    if (count < 3) {
                        recentAnnouncements.add(a);
                        count++;
                    }
                }
            }
            request.setAttribute("recentAnnouncements", recentAnnouncements);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi tải dữ liệu bảng điều khiển.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/resident/homepage.jsp").forward(request, response);
    }
}