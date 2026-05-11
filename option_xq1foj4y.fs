// Ejemplo de uso del tipo Option en F# para manejar valores nulos

// Función que puede retornar None o Some(valor)
let encontrarUsuario (id: int) : string option =
    if id > 0 then
        Some $"Usuario{id}"
    else
        None

// Función que maneja el Option sin usar null
let mostrarUsuario (usuario: string option) =
    match usuario with
    | Some nombre -> printfn "Encontrado: %s" nombre
    | None -> printfn "Usuario no encontrado"

// Uso de funciones de opción incorporadas
let obtenerLongitud (texto: string option) =
    texto |> Option.map (fun s -> s.Length) |> Option.defaultValue 0

// Programa principal
[<EntryPoint>]
let main argv =
    printfn "=== Ejemplo de Option en F# ===\n"
    
    // Caso con valor válido
    let usuario1 = encontrarUsuario 42
    mostrarUsuario usuario1
    
    // Caso sin valor (None en lugar de null)
    let usuario2 = encontrarUsuario -1
    mostrarUsuario usuario2
    
    // Ejemplo con Option.map
    let longitud = obtenerLongitud (Some "Hola Mundo")
    printfn "Longitud: %d" longitud
    
    let longitudVacia = obtenerLongitud None
    printfn "Longitud (None): %d" longitudVacia
    
    printfn "\nOption evita el uso de null y hace el código más seguro."
    
    0
