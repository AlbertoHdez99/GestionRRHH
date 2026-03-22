package com.udb.rrhh.datos;

import com.udb.rrhh.modelo.Contratacion;
import com.udb.rrhh.utilidades.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContratacionDAO {

    public List<Contratacion> listar() {
        List<Contratacion> lista = new ArrayList<>();
        String sql = "SELECT c.*, e.nombrePersona, d.nombreDepartamento " +
                     "FROM contrataciones c " +
                     "JOIN empleados e ON c.idEmpleado = e.idEmpleado " +
                     "JOIN departamento d ON c.idDepartamento = d.idDepartamento";
        
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Contratacion c = new Contratacion();
                c.setIdContratacion(rs.getInt("idContratacion"));
                c.setNombreEmpleado(rs.getString("nombrePersona"));
                c.setNombreDepto(rs.getString("nombreDepartamento"));
                c.setFechaContratacion(rs.getString("fechaContratacion"));
                c.setSalario(rs.getDouble("salario"));
                lista.add(c);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return lista;
    }

    public boolean insertar(Contratacion c) {
        String sql = "INSERT INTO contrataciones (idEmpleado, idDepartamento, idCargo, idTipoContratacion, fechaContratacion, salario, estado) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, c.getIdEmpleado());
            ps.setInt(2, c.getIdDepartamento());
            ps.setInt(3, c.getIdCargo());
            ps.setInt(4, c.getIdTipoContratacion());
            ps.setString(5, c.getFechaContratacion());
            ps.setDouble(6, c.getSalario());
            ps.setInt(7, 1); // Estado activo
            
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }
}