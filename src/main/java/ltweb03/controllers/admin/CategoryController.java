package ltweb03.controllers.admin;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig; // 1. Import thêm
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part; // 2. Import thêm

import ltweb03.entity.Category;
import ltweb03.services.CategoryServiceImpl;
import ltweb03.services.ICategoryService;

@WebServlet(urlPatterns = { "/admin/categories", "/admin/category/add", "/admin/category/insert",
        "/admin/category/edit", "/admin/category/update", "/admin/category/delete", "/admin/category/search" })

// 3. BẮT BUỘC CÓ DÒNG NÀY ĐỂ NHẬN FORM MULTIPART/FORM-DATA
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,      // 10MB
                 maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class CategoryController extends HttpServlet {

    private static final long serialVersionUID = 1L;
    public ICategoryService categoryService = new CategoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String url = req.getRequestURI();
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        if (url.contains("categories")) {
            List<Category> list = categoryService.findAll();
            req.setAttribute("listCate", list);
            req.getRequestDispatcher("/views/admin/category-list.jsp").forward(req, resp);
        } else if (url.contains("add")) {
            req.getRequestDispatcher("/views/admin/category-add.jsp").forward(req, resp);
        } else if (url.contains("edit")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Category category = categoryService.findById(id);
            req.setAttribute("cate", category);
            req.getRequestDispatcher("/views/admin/category-edit.jsp").forward(req, resp);
        } else if (url.contains("delete")) {
            String id = req.getParameter("id");
            try {
                categoryService.delete(Integer.parseInt(id));
            } catch (Exception e) {
                e.printStackTrace();
            }
            resp.sendRedirect(req.getContextPath() + "/admin/categories");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String url = req.getRequestURI();
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        if (url.contains("insert")) {
            // Lấy dữ liệu text
            String categoryname = req.getParameter("categoryname");
            String categorycode = req.getParameter("categorycode");
            
            // Xử lý lỗi null khi ép kiểu status
            String statusStr = req.getParameter("status");
            int status = (statusStr != null) ? Integer.parseInt(statusStr) : 0;

            Category category = new Category();
            category.setCategoryName(categoryname);
            category.setCategoryCode(categorycode);
            category.setStatus(status);

            // 4. LOGIC UPLOAD FILE MỚI
            try {
                Part part = req.getPart("images");
                if (part != null && part.getSize() > 0) {
                    String filename = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    // Đổi tên file để tránh trùng (thêm thời gian vào tên)
                    String ext = filename.substring(filename.lastIndexOf(".") + 1);
                    String fname = System.currentTimeMillis() + "." + ext;
                    
                    // Đường dẫn lưu file (Server path)
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdir();
                    
                    part.write(uploadPath + File.separator + fname);
                    category.setImages(fname); // Lưu tên file mới vào DB
                } else {
                    category.setImages(""); // Không có ảnh
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            categoryService.insert(category);
            resp.sendRedirect(req.getContextPath() + "/admin/categories");
        } 
        else if (url.contains("update")) {
            int categoryid = Integer.parseInt(req.getParameter("categoryid"));
            String categoryname = req.getParameter("categoryname");
            String categorycode = req.getParameter("categorycode");
            
            String statusStr = req.getParameter("status");
            int status = (statusStr != null) ? Integer.parseInt(statusStr) : 0;

            // Lấy thông tin cũ để giữ lại ảnh nếu user không upload ảnh mới
            Category oldCategory = categoryService.findById(categoryid);
            String image = oldCategory.getImages(); // Mặc định lấy ảnh cũ

            Category category = new Category();
            category.setCategoryId(categoryid);
            category.setCategoryName(categoryname);
            category.setCategoryCode(categorycode);
            category.setStatus(status);

            // Logic upload cho update
            try {
                Part part = req.getPart("images");
                if (part != null && part.getSize() > 0) {
                    String filename = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    String ext = filename.substring(filename.lastIndexOf(".") + 1);
                    String fname = System.currentTimeMillis() + "." + ext;
                    
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdir();
                    
                    part.write(uploadPath + File.separator + fname);
                    image = fname; // Có ảnh mới thì cập nhật tên mới
                } 
                // Nếu không chọn ảnh mới, biến image vẫn giữ giá trị cũ
            } catch (Exception e) {
                e.printStackTrace();
            }
            
            category.setImages(image);
            categoryService.update(category);
            resp.sendRedirect(req.getContextPath() + "/admin/categories");
        }
    }
}