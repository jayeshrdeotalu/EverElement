package com.smartshopping.repository;
import com.smartshopping.model.Wishlist;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;
import java.util.List;
@Repository
public interface WishlistRepository extends JpaRepository<Wishlist, Long> {}