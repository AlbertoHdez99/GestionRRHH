package com.udb.rrhh.datos;

import com.udb.rrhh.modelo.Cargo;
import com.udb.rrhh.utilidades.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CargoDAO {

    public List<Cargo> listar() {
        List<Cargo> lista = new ArrayList<>();
        String sql = "SELECT * FROM cargos"; 
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Cargo c = new Cargo();
                c.setIdCargo(rs.getInt("idCargo"));
                // Aquí ya lo tenías bien (columna 'cargo')
                c.setNombreCargo(rs.getString("cargo")); 
                lista.add(c);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return lista;
    }

    public boolean insertar(Cargo c) {
        // AQUÍ ESTÁ EL CAMBIO CLAVE:
        String sql = "INSERT INTO cargos (cargo) VALUES (?)"; 
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, c.getNombreCargo());
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }
}