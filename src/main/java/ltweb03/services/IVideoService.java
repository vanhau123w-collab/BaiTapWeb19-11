package ltweb03.services;

import java.util.List;
import ltweb03.entity.Video;

public interface IVideoService {
    
    Video findById(String videoId);
    
    List<Video> findAll();
    
    void insert(Video video);
    
    void update(Video video);
    
    void delete(String videoId);
    
    List<Video> findByTitle(String title);
}