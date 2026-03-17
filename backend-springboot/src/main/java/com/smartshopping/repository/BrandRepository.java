package com.smartshopping.repository;
import com.smartshopping.model.Brand;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;
import java.util.List;
@Repository
public interface BrandRepository extends JpaRepository<Brand, Long> {}