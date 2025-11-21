package ltweb03.services;

import java.util.List;
import ltweb03.dao.IVideoDao;
import ltweb03.dao.VideoDaoImpl;
import ltweb03.entity.Video;
import ltweb03.services.IVideoService;

public class VideoServiceImpl implements IVideoService {

    IVideoDao videoDao = new VideoDaoImpl();

    @Override
    public void insert(Video video) {
        videoDao.insert(video);
    }

    @Override
    public void update(Video video) {
        videoDao.update(video);
    }

    @Override
    public void delete(String videoId) {
        try {
            videoDao.delete(videoId);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Video findById(String videoId) {
        return videoDao.findById(videoId);
    }

    @Override
    public List<Video> findAll() {
        return videoDao.findAll();
    }

    @Override
    public List<Video> findByTitle(String title) {
        return videoDao.findByTitle(title);
    }
}