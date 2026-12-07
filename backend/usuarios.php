<?php

require_once __DIR__ . "/helpers.php";
requerir_sesion();

$yo = (int)$_SESSION["usuario_id"];
$id = (int)($_GET["id"] ?? 0);

function revisar_intentos(): void
{
    $ahora = time();
    $_SESSION["intentos_login"] = array_values(array_filter(
        $_SESSION["intentos_login"] ?? [], fn($t) => $t > $ahora - 300
    ));
    if (count($_SESSION["intentos_login"]) >= 5) {
        fallo("Demasiados intentos. Esperá unos minutos e intentá de nuevo.", 429);
    }
}

function confirmar_contrasena(PDO $conexion, int $yo, $actual): void
{
    revisar_intentos();
    $stmt = $conexion->prepare("SELECT contrasena FROM usuarios WHERE id = ?");
    $stmt->execute([$yo]);
    $hash = $stmt->fetchColumn();
    if (!$hash || !password_verify((string)$actual, $hash)) {
        $_SESSION["intentos_login"][] = time();
        fallo("Tu contraseña actual no es correcta.", 403);
    }
}

function validar_contrasena(string $clave): void
{
    if (strlen($clave) < 8) {
        fallo("La contraseña debe tener al menos 8 caracteres.");
    }
    if (!preg_match('/[A-Za-z]/', $clave) || !preg_match('/\d/', $clave)) {
        fallo("La contraseña debe combinar letras y números.");
    }
}

function lista(PDO $conexion, int $yo): array
{
    $filas = $conexion->query("SELECT id, usuario, nombre FROM usuarios ORDER BY id")->fetchAll();
    return array_map(fn($f) => [
        "id"      => (int)$f["id"],
        "usuario" => $f["usuario"],
        "nombre"  => $f["nombre"],
        "yo"      => (int)$f["id"] === $yo,
    ], $filas);
}

switch (metodo()) {

    case "GET":
        exito(lista($conexion, $yo));

    case "POST":
        $d = entrada();
        confirmar_contrasena($conexion, $yo, $d["actual"] ?? "");

        $usuario = trim((string)($d["usuario"] ?? ""));
        $nombre = texto($d["nombre"] ?? "", 100);
        $clave = (string)($d["contrasena"] ?? "");

        if (!preg_match('/^[A-Za-z0-9._-]{3,50}$/', $usuario)) {
            fallo("El usuario debe tener entre 3 y 50 caracteres: letras, números, punto, guion o guion bajo.");
        }
        if (mb_strlen($nombre) < 2) {
            fallo("Escribí el nombre de la persona.");
        }
        validar_contrasena($clave);

        $existe = $conexion->prepare("SELECT 1 FROM usuarios WHERE usuario = ?");
        $existe->execute([$usuario]);
        if ($existe->fetch()) {
            fallo("Ya existe un usuario con ese nombre de usuario.", 409);
        }

        $conexion->prepare("INSERT INTO usuarios (usuario, nombre, contrasena) VALUES (?, ?, ?)")
            ->execute([$usuario, $nombre, password_hash($clave, PASSWORD_DEFAULT)]);
        exito(lista($conexion, $yo), "Usuario registrado.", 201);

    case "PUT":
        $d = entrada();
        confirmar_contrasena($conexion, $yo, $d["actual"] ?? "");

        $stmt = $conexion->prepare("SELECT id FROM usuarios WHERE id = ?");
        $stmt->execute([$id]);
        if (!$stmt->fetch()) {
            fallo("Usuario no encontrado.", 404);
        }

        $nombre = texto($d["nombre"] ?? "", 100);
        if (mb_strlen($nombre) < 2) {
            fallo("Escribí el nombre de la persona.");
        }
        $nueva = (string)($d["nueva"] ?? "");
        if ($nueva !== "") {
            validar_contrasena($nueva);
        }

        $conexion->prepare("UPDATE usuarios SET nombre = ? WHERE id = ?")->execute([$nombre, $id]);
        if ($nueva !== "") {
            $conexion->prepare("UPDATE usuarios SET contrasena = ? WHERE id = ?")
                ->execute([password_hash($nueva, PASSWORD_DEFAULT), $id]);
        }
        if ($id === $yo) {
            $_SESSION["nombre"] = $nombre;
        }
        exito(lista($conexion, $yo), "Cambios guardados.");

    case "DELETE":
        if ($id === $yo) {
            fallo("No podés eliminar tu propio usuario mientras tenés la sesión abierta.");
        }
        $total = (int)$conexion->query("SELECT COUNT(*) FROM usuarios")->fetchColumn();
        if ($total <= 1) {
            fallo("Debe quedar al menos un usuario.");
        }
        $d = entrada();
        confirmar_contrasena($conexion, $yo, $d["actual"] ?? "");

        $stmt = $conexion->prepare("DELETE FROM usuarios WHERE id = ?");
        $stmt->execute([$id]);
        if ($stmt->rowCount() === 0) {
            fallo("Usuario no encontrado.", 404);
        }
        exito(lista($conexion, $yo), "Usuario eliminado.");

    default:
        fallo("Método no permitido.", 405);
}
