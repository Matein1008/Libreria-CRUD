<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registro de estudiante</title>
</head>
<body>
<form action="registroestudiante.php" method="post">
<h2>Nuevo Estudiante</h2>
<label for="nombre">Nombre:</label>
<input type="text" id="nombre" name="nombre" required>
<label for="apellido">Apellido:</label>
<input type="text" id="apellido" name="apellido" step="0.01" min="0" required>
<label for="curso">Curso:</label>
<input type="text" id="curso" name="curso" min="0" required>
<label for="numtelefono">Telefono:</label>
<input type="number" id="numtelefono" name="numtelefono" required>
<label for="contrasenia">Contraseña:</label>
<input type="password" id="contrasenia" name="contrasenia" required>
<input type="submit" value="Registrar">
</form>
</body>
</html>