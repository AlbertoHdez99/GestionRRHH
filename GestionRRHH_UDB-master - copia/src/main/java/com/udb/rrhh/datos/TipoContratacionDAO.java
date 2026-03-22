package com.udb.rrhh.datos;

import com.udb.rrhh.modelo.TipoContratacion;
import com.udb.rrhh.utilidades.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TipoContratacionDAO {

    public List<TipoContratacion> listar() {
        List<TipoContratacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM tipocontratacion"; 
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                TipoContratacion t = new TipoContratacion();
                t.setIdTipoContratacion(rs.getInt("idTipoContratacion"));
                // NOMBRE EXACTO SEGÚN TU IMAGEN: tipoContratacion
                t.setNombreTipo(rs.getString("tipoContratacion")); 
                lista.add(t);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return lista;
    }

    public boolean insertar(TipoContratacion t) {
        // NOMBRE EXACTO SEGÚN TU IMAGEN: tipoContratacion
        String sql = "INSERT INTO tipocontratacion (tipoContratacion) VALUES (?)";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, t.getNombreTipo());
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }
}