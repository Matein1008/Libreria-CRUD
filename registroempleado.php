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
$curso = $_POST['carnetidentidad'];
$contrasenia = $_POST['contrasenia'];
$sql = "INSERT INTO producto (nombre, apellido, numtelefono, contrasenia) " .
"VALUES ('$nombre', '$apellido', '$curso','$contrasenia')";
if ($conexion->query($sql) === TRUE) {
echo "Nuevo Empleado creado exitosamente";
} else {
echo "Error: " . $sql . "<br>" . $conexion->error;
}
$conexion->close();
?>
<br><br>
<a href="formregistroempleado.php">Registrar otro Empleado</a> |
<a href="empleados.php">Ver Empleados</a>