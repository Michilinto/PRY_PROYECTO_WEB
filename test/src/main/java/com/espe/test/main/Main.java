package com.espe.test.main;

import com.espe.test.dao.BookDAO;
import com.espe.test.model.Book;

import java.math.BigDecimal;
import java.util.List;

public class Main {
    public static void main(String[] args){
        System.out.println("Hola mundo");

        BookDAO bookDAO = new BookDAO();

        List<Book> books = bookDAO.findAll();
        for(Book b : books){
            System.out.println(b.getTitle());
        }

        System.out.println("====== Busqueda por id ======");

        try {
            Book book = bookDAO.findById(2);
            System.out.println(book.getAuthor());
        } catch (RuntimeException e) {
            System.out.println("Error: " + e.getMessage());
        }

        /*System.out.println("====== Nuevo libro ======");
        Book book1 = new Book();
        book1.setTitle("Libro 5");
        book1.setAuthor("Autor 5");
        book1.setPrice(new BigDecimal("5.0"));

        System.out.println("Libro nuevo:" + bookDAO.create(book1));
        System.out.println("/--------/");*/

        System.out.println("====== Actualizar libro ======");
        Book bookU = bookDAO.findById(6);

        // 2. Modificar los datos
        bookU.setTitle("Libro Actualizado");
        bookU.setAuthor("Autor Actualizado");
        bookU.setPrice(new BigDecimal("9.99"));

        // 3. Intentar actualizar
        boolean actualizado = bookDAO.update(bookU);

        if (actualizado) {
            System.out.println("Libro actualizado correctamente: " + bookU.getTitle());
        } else {
            System.out.println("No se pudo actualizar el libro con ID: " + 6);
        }

        System.out.println("====== Eliminar libro ======");
        Book bookE = bookDAO.findById(8);

        // 2. Intentar eliminar
        boolean eliminado = bookDAO.delete(bookE.getId());

        if (eliminado) {
            System.out.println("Libro eliminado correctamente: " + bookE.getTitle());
        } else {
            System.out.println("No se pudo eliminar el libro con ID: " + 8);
        }
    }


}
