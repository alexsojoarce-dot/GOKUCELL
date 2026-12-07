<?php

require_once __DIR__ . "/helpers.php";
requerir_sesion();

if (metodo() !== "GET") { fallo("Método no permitido.", 405); }

$porEstado = array_fill_keys(ESTADOS_TELEFONO, 0);
foreach ($conexion->query("SELECT estado, COUNT(*) total FROM telefonos GROUP BY estado") as $f) {
    $porEstado[$f["estado"]] = (int)$f["total"];
}

$inv = $conexion->query("SELECT COUNT(*) total,
        COALESCE(SUM(precio IS NOT NULL), 0) con_precio,
        COUNT(DISTINCT categoria) categorias
    FROM productos")->fetch();

$gar = $conexion->query("SELECT COUNT(*) total,
        COALESCE(SUM(fecha_vencimiento >= CURDATE()), 0) vigentes,
        COALESCE(SUM(fecha_vencimiento >= CURDATE() AND fecha_vencimiento <= DATE_ADD(CURDATE(), INTERVAL 30 DAY)), 0) por_vencer,
        COALESCE(SUM(fecha_vencimiento < CURDATE()), 0) vencidas
    FROM garantias")->fetch();

$recientes = $conexion->query("SELECT t.marca, t.modelo, t.cliente, t.estado, t.fecha_recepcion,
        COALESCE(t.foto, m.imagen) foto
    FROM telefonos t LEFT JOIN modelos m ON m.marca = t.marca AND m.modelo = t.modelo
    ORDER BY t.fecha_recepcion DESC, t.id DESC LIMIT 5")->fetchAll();

exito([
    "telefonos" => [
        "total"     => array_sum($porEstado),
        "porEstado" => $porEstado,
        "recientes" => array_map(fn($f) => [
            "brand" => $f["marca"], "model" => $f["modelo"], "customer" => $f["cliente"],
            "status" => $f["estado"], "received" => $f["fecha_recepcion"], "photo" => $f["foto"] ?? ""
        ], $recientes),
    ],
    "productos" => [
        "total"       => (int)$inv["total"],
        "conPrecio"   => (int)$inv["con_precio"],
        "sinPrecio"   => (int)$inv["total"] - (int)$inv["con_precio"],
        "categorias"  => (int)$inv["categorias"],
    ],
    "garantias" => [
        "total"     => (int)$gar["total"],
        "vigentes"  => (int)$gar["vigentes"],
        "porVencer" => (int)$gar["por_vencer"],
        "vencidas"  => (int)$gar["vencidas"],
    ],
]);
