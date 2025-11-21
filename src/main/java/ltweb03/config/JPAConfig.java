package ltweb03.config;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JPAConfig {
    public static EntityManager getEntityManager() {
        EntityManagerFactory factory = Persistence.createEntityManagerFactory("MyPu");
        return factory.createEntityManager();
    }
    public static void main(String[] args) {
        EntityManager enma = getEntityManager();
        System.out.println("Kết nối thành công! Đang tạo bảng...");
        enma.close();
    }
}