<?php
$servidor = "localhost";
$usuario = "root";
$contrasena = "";
$basededatos = "Libreria";
$conexion = new mysqli($servidor, $usuario, $contrasena, $basededatos);
if ($conexion->connect_error) {
die("Conexión fallida: " . $conexion->connect_error);
}
$nombre = $_POST['nombre'];
$apellido = $_POST['apellido'];
$curso = $_POST['curso'];
$numtelefono = $_POST['numtelefono'];
$contrasenia = $_POST['contrasenia'];
$sql = "INSERT INTO producto (nombre, apellido, curso, numtelefono, contrasenia) " .
"VALUES ('$nombre', '$apellido', '$curso', '$numtelefono', '$contrasenia')";
if ($conexion->query($sql) === TRUE) {
echo "Nuevo Estudiante creado exitosamente";
} else {
echo "Error: " . $sql . "<br>" . $conexion->error;
}
$conexion->close();
?>
<br><br>
<a href="formregistroestudiante.php">Registrar otro Estudiante</a> |
<a href="estudiantes.php">Ver Estudiantes</a>