<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Cargos - UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-success mb-4">
    <div class="container">
        <a class="navbar-brand" href="EmpleadoController">Sistema RRHH - Cargos</a>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white"><h5>Nuevo Cargo</h5></div>
                <div class="card-body">
                    <form action="CargoController" method="POST">
                        <input type="hidden" name="accion" value="guardar">
                        <div class="mb-3">
                            <label class="form-label">Nombre del Cargo</label>
                            <input type="text" name="nombreCargo" class="form-control" required>
                        </div>
                        <button type="submit" class="btn btn-success w-100">Guardar Cargo</button>
                    </form>
                </div>
            </div>
        </div>
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header d-flex justify-content-between">
                    <h5>Listado de Cargos Disponibles</h5>
                    <a href="CargoController?accion=listar" class="btn btn-sm btn-outline-success">Actualizar</a>
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Nombre del Cargo</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${listaCargos}">
                                <tr>
                                    <td>${c.idCargo}</td>
                                    <td>${c.nombreCargo}</td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty listaCargos}">
                                <tr><td colspan="2" class="text-center text-muted">No hay cargos registrados.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>