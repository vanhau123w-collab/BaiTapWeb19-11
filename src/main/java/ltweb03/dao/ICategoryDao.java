package ltweb03.dao;

import java.util.List;
import ltweb03.entity.Category;

public interface ICategoryDao {
    List<Category> findAll();
    Category findById(int categoryId);
    void insert(Category category);
    void update(Category category);
    void delete(int categoryId) throws Exception;
    List<Category> findByName(String keyword); // Tìm kiếm danh mục (Optional)
}