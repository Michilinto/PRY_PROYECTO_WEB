package com.espe.test.dao;

import com.espe.test.model.Book;
import com.espe.test.utils.DB;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {
    public List<Book> findAll(){
        String sql = "select id, title, author, price from book order by id ASC;";
        List<Book> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DB.getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while(rs.next()){
                Book bookTemp = new Book();
                bookTemp.setId(rs.getLong("id"));
                bookTemp.setAuthor(rs.getString("author"));
                bookTemp.setTitle(rs.getString("title"));
                bookTemp.setPrice(rs.getBigDecimal("price"));
                list.add(bookTemp);
            }
            return list;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException ignored) {}
            DB.closeConnection(conn);
        }
    }

    public Book findById(long id){
        String sql = "select id, title, author, price from book where id = ?;";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DB.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setLong(1, id);
            rs = ps.executeQuery();

            if (!rs.next()) {
                throw new RuntimeException("No existe un libro con el ID: " + id);
            }

            return new Book(
                    rs.getLong("id"),
                    rs.getString("title"),
                    rs.getString("author"),
                    rs.getBigDecimal("price")
            );

        } catch (SQLException e) {
            throw new RuntimeException("Error al buscar el libro con ID: " + id, e);
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException ignored) {}
            DB.closeConnection(conn);
        }
    }


    //  PARA LA SIGUIENTE CLASE OPTIMIZAR EL CODIGO
    public Long create(Book book){
        String sql = "insert into book (title, author, price) values (?,?,?);";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try{
            conn = DB.getConnection();
            ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1,book.getTitle());
            ps.setString(2,book.getAuthor());
            ps.setBigDecimal(3,book.getPrice());

            ps.executeUpdate();
            rs = ps.getGeneratedKeys();
            if(rs.next()){
                return rs.getLong(1);
            }
            return null;
        } catch (SQLException e){
            throw new RuntimeException(e);
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException ignored) {}
            DB.closeConnection(conn);
        }

    }

    public boolean update (Book book){
        String sql = "update book set title = ?, author = ?, price = ? where id = ?;";
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DB.getConnection();
            ps = conn.prepareStatement(sql);

            ps.setString(1,book.getTitle());
            ps.setString(2,book.getAuthor());
            ps.setBigDecimal(3,book.getPrice());

            ps.setLong(4,book.getId());

            return ps.executeUpdate() == 1;
        } catch (SQLException e){
            throw new RuntimeException(e);
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException ignored) {}
            DB.closeConnection(conn);
        }
    }

    public boolean delete(long id){
        String sql = "delete from book where id = ?;";
        Connection conn = null;
        PreparedStatement ps = null;

        try{
            conn = DB.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setLong(1,id);

            return ps.executeUpdate() == 1;

        } catch (SQLException e){
            throw new RuntimeException(e);

        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException ignored) {}
            DB.closeConnection(conn);
        }
    }
}
