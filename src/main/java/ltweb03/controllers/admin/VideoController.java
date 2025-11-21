package ltweb03.controllers.admin;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ltweb03.entity.Video;
import ltweb03.services.IVideoService;
import ltweb03.services.VideoServiceImpl;

@WebServlet(urlPatterns = { "/admin/videos", "/admin/video/search" }) // URL cho video
public class VideoController extends HttpServlet {

    private static final long serialVersionUID = 1L;
    // Gọi Service
    IVideoService videoService = new VideoServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String url = req.getRequestURI();
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        if (url.contains("videos") || url.contains("search")) {
            String keyword = req.getParameter("keyword");
            List<Video> listVideo;

            if (keyword != null && !keyword.isEmpty()) {
                listVideo = videoService.findByTitle(keyword);
            } else {
                listVideo = videoService.findAll();
            }

            req.setAttribute("listVideo", listVideo);
            req.setAttribute("keyword", keyword); 
            req.getRequestDispatcher("/views/admin/video-list.jsp").forward(req, resp);
        }
    }
}