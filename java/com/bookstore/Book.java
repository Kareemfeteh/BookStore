package com.bookstore;

public class Book {
	String Title;
	String Author;
	int ISBN;
	int Price;
	String Description;
	String Genre;
	int stockQuantity;
	double Rating;
	String URL;
	
	public Book(String title, String author, int iSBN, int price, String description, String genre, int stockQuantity,
			double rating, String URL) {
		super();
		Title = title;
		Author = author;
		ISBN = iSBN;
		Price = price;
		Description = description;
		Genre = genre;
		this.stockQuantity = stockQuantity;
		Rating = rating;
		this.URL=URL;
	}
	
	public String getURL() {
		return URL;
	}

	public void setURL(String uRL) {
		URL = uRL;
	}

	public Book() {
		super();
		// TODO Auto-generated constructor stub
	}

	public String getTitle() {
		return Title;
	}
	
	public void setTitle(String title) {
		Title = title;
	}
	
	public String getAuthor() {
		return Author;
	}
	
	public void setAuthor(String author) {
		Author = author;
	}
	
	public int getISBN() {
		return ISBN;
	}
	
	public void setISBN(int iSBN) {
		ISBN = iSBN;
	}
	
	public int getPrice() {
		return Price;
	}
	
	public void setPrice(int price) {
		Price = price;
	}
	
	public String getDescription() {
		return Description;
	}
	
	public void setDescription(String description) {
		Description = description;
	}
	
	public String getGenre() {
		return Genre;
	}
	
	public void setGenre(String genre) {
		Genre = genre;
	}
	
	public int getStockQuantity() {
		return stockQuantity;
	}
	
	public void setStockQuantity(int stockQuantity) {
		this.stockQuantity = stockQuantity;
	}
	
	public double getRating() {
		return Rating;
	}
	
	public void setRating(double rating) {
		Rating=rating;
	}

}	