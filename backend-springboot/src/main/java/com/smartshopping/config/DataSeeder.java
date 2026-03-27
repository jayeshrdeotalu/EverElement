package com.smartshopping.config;

import com.smartshopping.model.Category;
import com.smartshopping.model.Product;
import com.smartshopping.repository.CategoryRepository;
import com.smartshopping.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class DataSeeder implements CommandLineRunner {

    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private ProductRepository productRepository;

    @Override
    public void run(String... args) throws Exception {
        if (categoryRepository.count() == 0) {
            Category shoes = new Category();
            shoes.setName("Shoes");
            shoes.setImageUrl("https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&q=80");

            Category clothes = new Category();
            clothes.setName("Clothes");
            clothes.setImageUrl("https://images.unsplash.com/photo-1523381210434-271e8be1f52b?w=500&q=80");

            Category electronics = new Category();
            electronics.setName("Electronics");
            electronics.setImageUrl("https://images.unsplash.com/photo-1498049794561-7780e7231661?w=500&q=80");

            Category makeup = new Category();
            makeup.setName("Make Up Products");
            makeup.setImageUrl("https://images.unsplash.com/photo-1596462502278-27bf840334ef?w=500&q=80");

            categoryRepository.saveAll(List.of(shoes, clothes, electronics, makeup));

            // Fetch saved categories to get their IDs
            List<Category> savedCategories = categoryRepository.findAll();
            Long shoesId = savedCategories.stream().filter(c -> c.getName().equals("Shoes")).findFirst().get().getId();
            Long clothesId = savedCategories.stream().filter(c -> c.getName().equals("Clothes")).findFirst().get().getId();
            Long electronicsId = savedCategories.stream().filter(c -> c.getName().equals("Electronics")).findFirst().get().getId();
            Long makeupId = savedCategories.stream().filter(c -> c.getName().equals("Make Up Products")).findFirst().get().getId();

            if (productRepository.count() == 0) {
                // Shoes Products
                Product p1 = new Product(null, "Nike Air Max", "Premium running shoes with excellent cushioning.", 120.0, 4.8, "https://images.unsplash.com/photo-1605348532760-6753d2c43329?w=500&q=80", shoesId, null);
                Product p2 = new Product(null, "Leather Loafers", "Elegant slip-on brown leather loafers for formal wear.", 85.0, 4.5, "https://images.unsplash.com/photo-1614252235316-84d0b45a7300?w=500&q=80", shoesId, null);
                
                // Clothes Products
                Product p3 = new Product(null, "Classic Denim Jacket", "Timeless blue denim jacket for casual outings.", 60.0, 4.7, "https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=500&q=80", clothesId, null);
                Product p4 = new Product(null, "White Cotton T-Shirt", "100% pure cotton essential basic tee.", 25.0, 4.6, "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80", clothesId, null);

                // Electronics Products
                Product p5 = new Product(null, "Sony Wireless Headphones", "Noise-cancelling over-ear headphones with deep bass.", 299.99, 4.9, "https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=500&q=80", electronicsId, null);
                Product p6 = new Product(null, "Apple Watch Series 9", "Advanced fitness and health tracking smartwatch.", 399.0, 4.8, "https://images.unsplash.com/photo-1579586337278-3befd40fd17a?w=500&q=80", electronicsId, null);

                // Makeup Products
                Product p7 = new Product(null, "MAC Ruby Matte Lipstick", "Long-lasting vivid red matte lipstick.", 22.5, 4.7, "https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=500&q=80", makeupId, null);
                Product p8 = new Product(null, "Pro Foundation Palette", "Full coverage liquid foundation for all skin tones.", 45.0, 4.6, "https://images.unsplash.com/photo-1631214500115-598fc2cb8d2d?w=500&q=80", makeupId, null);

                productRepository.saveAll(List.of(p1, p2, p3, p4, p5, p6, p7, p8));
            }
        }
    }
}
