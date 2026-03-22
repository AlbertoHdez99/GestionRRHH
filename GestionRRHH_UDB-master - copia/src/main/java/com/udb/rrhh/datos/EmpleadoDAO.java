package com.udb.rrhh.datos;

import com.udb.rrhh.modelo.Empleado;
import com.udb.rrhh.utilidades.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmpleadoDAO {

    public List<Empleado> listar() {
        List<Empleado> lista = new ArrayList<>();
        String sql = "SELECT * FROM empleados";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Empleado e = new Empleado();
                e.setIdEmpleado(rs.getInt("idEmpleado"));
                e.setNombrePersona(rs.getString("nombrePersona"));
                e.setNumeroDui(rs.getString("numeroDui")); // Nombre exacto de tu MySQL
                lista.add(e);
            }
        } catch (SQLException ex) { ex.printStackTrace(); }
        return lista;
    }

    public boolean insertar(Empleado e) {
        String sql = "INSERT INTO empleados (nombrePersona, numeroDui) VALUES (?, ?)";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, e.getNombrePersona());
            ps.setString(2, e.getNumeroDui()); // Nombre exacto de tu MySQL
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) { return false; }
    }

    public boolean actualizar(Empleado e) {
        String sql = "UPDATE empleados SET nombrePersona = ?, numeroDui = ? WHERE idEmpleado = ?";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, e.getNombrePersona());
            ps.setString(2, e.getNumeroDui()); // Nombre exacto de tu MySQL
            ps.setInt(3, e.getIdEmpleado());
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) { return false; }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM empleados WHERE idEmpleado = ?";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) { return false; }
    }

    public Empleado obtenerPorId(int id) {
        Empleado e = null;
        String sql = "SELECT * FROM empleados WHERE idEmpleado = ?";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                e = new Empleado();
                e.setIdEmpleado(rs.getInt("idEmpleado"));
                e.setNombrePersona(rs.getString("nombrePersona"));
                e.setNumeroDui(rs.getString("numeroDui"));
            }
        } catch (SQLException ex) { ex.printStackTrace(); }
        return e;
    }
}