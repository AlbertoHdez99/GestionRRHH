<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Departamentos - UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="EmpleadoController">Sistema RRHH - Departamentos</a>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white"><h5>Nuevo Departamento</h5></div>
                <div class="card-body">
                    <form action="DeptoController" method="POST">
                        <input type="hidden" name="accion" value="guardar">
                        <div class="mb-3">
                            <label class="form-label">Nombre del Departamento</label>
                            <input type="text" name="nombreDepto" class="form-control" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Guardar</button>
                    </form>
                </div>
            </div>
        </div>
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header d-flex justify-content-between">
                    <h5>Listado de Departamentos</h5>
                    <a href="DeptoController?accion=listar" class="btn btn-sm btn-outline-primary">Actualizar</a>
                </div>
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Nombre Departamento</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="d" items="${listaDeptos}">
                            <tr>
                                <td>${d.idDepartamento}</td>
                                <td>${d.nombreDepartamento}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>