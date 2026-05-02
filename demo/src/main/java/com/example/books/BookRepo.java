package com.example.books;

import org.springframework.data.jpa.repository.*;
import java.util.List;

public interface BookRepo extends JpaRepository<Book, Long> {

    @Query("SELECT b.title, a.name FROM Book b JOIN b.author a")
    List<Object[]> getBookAuthor();
}