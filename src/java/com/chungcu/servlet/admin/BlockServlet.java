package com.chungcu.servlet.admin;

import com.chungcu.dao.BlockDAO;
import com.chungcu.model.Block;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "BlockServlet", urlPatterns = {"/admin/blocks"})
public class BlockServlet extends HttpServlet {

    private final BlockDAO blockDAO = new BlockDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Block> blocks = blockDAO.findAll();
            request.setAttribute("blocks", blocks);
            request.getRequestDispatcher("/WEB-INF/jsp/admin/blocks.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin/blocks.jsp").forward(request, response);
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
            doDeleteBlock(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/blocks");
        }
    }

    private void doAdd(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String code = request.getParameter("code");
        String name = request.getParameter("name");
        if (code == null || code.trim().isEmpty() || name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "Mã và Tên tòa nhà không được để trống.");
            doGet(request, response);
            return;
        }
        try {
            Block b = new Block();
            b.setCode(code.trim().toUpperCase());
            b.setName(name.trim());
            if (blockDAO.insert(b)) {
                response.sendRedirect(request.getContextPath() + "/admin/blocks?msg=added");
            } else {
                request.setAttribute("error", "Không thể thêm tòa nhà.");
                doGet(request, response);
            }
        } catch (SQLException e) {
            String errMsg = "Lỗi: " + e.getMessage();
            if (e.getErrorCode() == 2627 || (e.getMessage() != null && e.getMessage().contains("UNIQUE"))) {
                errMsg = "Mã tòa nhà đã tồn tại. Vui lòng chọn mã khác.";
            }
            request.setAttribute("error", errMsg);
            doGet(request, response);
        }
    }

    private void doEdit(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String idStr = request.getParameter("id");
        String code = request.getParameter("code");
        String name = request.getParameter("name");
        if (idStr == null || code == null || code.trim().isEmpty() || name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "Thiếu thông tin bắt buộc.");
            doGet(request, response);
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            Block b = new Block();
            b.setId(id);
            b.setCode(code.trim().toUpperCase());
            b.setName(name.trim());
            if (blockDAO.update(b)) {
                response.sendRedirect(request.getContextPath() + "/admin/blocks?msg=updated");
            } else {
                request.setAttribute("error", "Không thể cập nhật tòa nhà.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doDeleteBlock(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/admin/blocks");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (blockDAO.delete(id)) {
                response.sendRedirect(request.getContextPath() + "/admin/blocks?msg=deleted");
            } else {
                request.setAttribute("error", "Không thể xóa tòa nhà (có thể đã bị xóa trước đó).");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            String errMsg = e.getMessage();
            if (errMsg != null && (errMsg.contains("REFERENCE") || errMsg.contains("FK_") || errMsg.contains("FOREIGN KEY"))) {
                errMsg = "Không thể xóa: tòa nhà này đang có căn hộ liên kết.";
            } else {
                errMsg = "Lỗi xóa: " + errMsg;
            }
            request.setAttribute("error", errMsg);
            doGet(request, response);
        }
    }
}
