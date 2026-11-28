<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registro de empleado</title>
</head>
<body>
<form action="registroempleado.php" method="post">
<h2>Nuevo Empleado</h2>
<label for="nombre">Nombre:</label>
<input type="text" id="nombre" name="nombre" required>
<label for="apellido">Apellido:</label>
<input type="text" id="apellido" name="apellido"required>
<label for="carnetidentidad">Carnet de identidad:</label>
<input type="number" id="carnetidentidad" name="carnetidentidad"required>
<label for="contrasenia">Contraseña:</label>
<input type="password" id="contrasenia" name="contrasenia" required>
<input type="submit" value="Registrar">
</form>
</body>
</html>