package com.example.books;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class DemoApplication {

	public static void main(String[] args) {
		SpringApplication.run(DemoApplication.class, args);
	}

	@Bean
	CommandLineRunner init(BookRepo repo, AuthorRepo aRepo){
		return args -> {

			Author a1 = aRepo.save(new Author(null,"J.K. Rowling"));
			Author a2 = aRepo.save(new Author(null,"George Orwell"));

			repo.save(new Book(null,"Harry Potter","Fantasy",a1));
			repo.save(new Book(null,"1984","Dystopian",a2));
			repo.save(new Book(null,"Animal Farm","Political",a2));
		};
	}
}