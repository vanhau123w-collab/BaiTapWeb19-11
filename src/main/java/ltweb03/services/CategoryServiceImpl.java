package ltweb03.services;

import java.util.List;
import ltweb03.dao.ICategoryDao;
import ltweb03.dao.CategoryDaoImpl;
import ltweb03.entity.Category;
import ltweb03.services.ICategoryService;

public class CategoryServiceImpl implements ICategoryService {
    
    // Gọi tầng DAO
    ICategoryDao categoryDao = new CategoryDaoImpl();

    @Override
    public List<Category> findAll() {
        return categoryDao.findAll();
    }

    @Override
    public Category findById(int categoryId) {
        return categoryDao.findById(categoryId);
    }

    @Override
    public void insert(Category category) {
        categoryDao.insert(category);
    }

    @Override
    public void update(Category category) {
        categoryDao.update(category);
    }

    @Override
    public void delete(int categoryId) {
        try {
            categoryDao.delete(categoryId);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Category> findByName(String keyword) {
        return categoryDao.findByName(keyword);
    }
}