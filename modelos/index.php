<?php

require_once __DIR__ . "/../backend/helpers.php";
requerir_sesion();

function mapear_modelo(array $f): array
{
    return ["id" => (int)$f["id"], "model" => $f["modelo"], "image" => $f["imagen"] ?? ""];
}

switch (metodo()) {

    case "GET":
        $marca = texto($_GET["marca"] ?? "", 50);
        if ($marca === "") { fallo("Elegí una marca."); }
        $stmt = $conexion->prepare("SELECT id, modelo, imagen FROM modelos WHERE marca = ? ORDER BY id");
        $stmt->execute([$marca]);
        exito(array_map("mapear_modelo", $stmt->fetchAll()));

    case "POST":
        $d = entrada();
        $marca = texto($d["brand"] ?? "", 50);
        $modelo = texto($d["model"] ?? "", 100);
        if ($marca === "" || $modelo === "" || $marca === "Otra") { fallo("Elegí la marca y el modelo."); }
        $imagen = guardar_foto($d["image"] ?? null, "modelo");
        if (!$imagen) { fallo("Elegí una imagen del modelo."); }

        $stmt = $conexion->prepare("SELECT id, imagen FROM modelos WHERE marca = ? AND modelo = ?");
        $stmt->execute([$marca, $modelo]);
        $actual = $stmt->fetch();
        if ($actual) {
            borrar_foto($actual["imagen"]);
            $conexion->prepare("UPDATE modelos SET imagen = ? WHERE id = ?")->execute([$imagen, $actual["id"]]);
            $id = (int)$actual["id"];
        } else {
            $conexion->prepare("INSERT INTO modelos (marca, modelo, imagen) VALUES (?, ?, ?)")->execute([$marca, $modelo, $imagen]);
            $id = (int)$conexion->lastInsertId();
        }
        exito(["id" => $id, "model" => $modelo, "image" => $imagen], "Imagen del modelo guardada.");

    default:
        fallo("Método no permitido.", 405);
}
