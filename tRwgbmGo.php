<?php

/**
 * Valida si una cadena tiene formato de correo electrónico válido.
 * 
 * @param string $email El correo electrónico a validar
 * @return bool True si es válido, false en caso contrario
 */
function validarCorreo($email) {
    // Verifica que el parámetro sea un string
    if (!is_string($email)) {
        return false;
    }
    
    // Elimina espacios en blanco del inicio y final
    $email = trim($email);
    
    // Verifica que no esté vacío
    if (empty($email)) {
        return false;
    }
    
    // Usa la función filter_var de PHP para validación
    // FILTER_VALIDATE_EMAIL valida el formato estándar de email
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
$correo1 = "usuario@dominio.com";
$correo2 = "correo.invalido";
$correo3 = "test+valido@ejemplo.es";

echo "Validando: $correo1 -> " . (validarCorreo($correo1) ? "Válido" : "Inválido") . "\n";
echo "Validando: $correo2 -> " . (validarCorreo($correo2) ? "Válido" : "Inválido") . "\n";
echo "Validando: $correo3 -> " . (validarCorreo($correo3) ? "Válido" : "Inválido") . "\n";

?>