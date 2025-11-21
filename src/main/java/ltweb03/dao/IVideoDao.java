package ltweb03.dao;

import java.util.List;
import ltweb03.entity.Video;

public interface IVideoDao {
    Video findById(String videoId);
    List<Video> findAll();
    void insert(Video video);
    void update(Video video);
    void delete(String videoId) throws Exception;

    List<Video> findByTitle(String title);
}