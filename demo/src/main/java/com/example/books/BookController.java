package com.example.books;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class BookController {

    @Autowired
    BookService service;

    @Autowired
    AuthorRepo authorRepo;

    @GetMapping("/")
    public String home(Model model){
        model.addAttribute("books", service.getAll());
        model.addAttribute("authors", authorRepo.findAll());
        return "home";
    }

    @PostMapping("/add")
    public String add(@ModelAttribute Book b){
        service.save(b);
        return "redirect:/";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model){
        model.addAttribute("book", service.getById(id));
        model.addAttribute("authors", authorRepo.findAll());
        return "edit";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute Book b){
        service.save(b);
        return "redirect:/";
    }

    @GetMapping("/report")
    @ResponseBody
    public String report(){
        StringBuilder sb = new StringBuilder();
        service.getBookAuthor().forEach(r -> {
            sb.append(r[0]).append(" - ").append(r[1]).append("<br>");
        });
        return sb.toString();
    }
}