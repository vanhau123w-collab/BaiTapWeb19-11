package ltweb03.services;

import java.util.List;
import ltweb03.entity.Category;

public interface ICategoryService {
    List<Category> findAll();
    Category findById(int categoryId);
    void insert(Category category);
    void update(Category category);
    void delete(int categoryId);
    List<Category> findByName(String keyword);
}