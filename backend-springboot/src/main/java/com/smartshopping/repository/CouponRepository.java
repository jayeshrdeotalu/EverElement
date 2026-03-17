package com.smartshopping.repository;
import com.smartshopping.model.Coupon;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;
import java.util.List;
@Repository
public interface CouponRepository extends JpaRepository<Coupon, Long> {}