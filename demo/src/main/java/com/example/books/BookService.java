package com.example.books;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookService {

    @Autowired
    BookRepo repo;

    public List<Book> getAll(){
        return repo.findAll();
    }

    public void save(Book b){
        repo.save(b);
    }

    public Book getById(Long id){
        return repo.findById(id).orElse(null);
    }

    public List<Object[]> getBookAuthor(){
        return repo.getBookAuthor();
    }
}