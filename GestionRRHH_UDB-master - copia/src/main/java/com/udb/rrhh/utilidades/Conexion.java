/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.udb.rrhh.utilidades;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 *
 * @author ferna
 */
public class Conexion {
    public static Connection conectar() {
        Connection con = null;
        // Datos de tu MySQL local
        String url = "jdbc:mysql://localhost:3306/gestionrrhh_udb?useSSL=false&serverTimezone=UTC";
        String user = "root";       // Tu usuario de MySQL
        String pass = ""; // La contraseña que pusiste al instalar MySQL
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, pass);
        } catch (Exception e) {
            System.out.println("Error de conexión: " + e.getMessage());
        }
        return con;
    }
}
