package com.udb.rrhh.modelo;

public class Empleado {
    private int idEmpleado;
    private String nombrePersona;
    private String numeroDui; // Cambiado para que coincida con tu imagen

    public Empleado() {}

    public int getIdEmpleado() { return idEmpleado; }
    public void setIdEmpleado(int idEmpleado) { this.idEmpleado = idEmpleado; }
    public String getNombrePersona() { return nombrePersona; }
    public void setNombrePersona(String nombrePersona) { this.nombrePersona = nombrePersona; }
    public String getNumeroDui() { return numeroDui; }
    public void setNumeroDui(String numeroDui) { this.numeroDui = numeroDui; }
}