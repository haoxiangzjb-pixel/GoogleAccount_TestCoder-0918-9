// Ejemplo del uso del tipo Option en F# para manejar valores nulos

// En F#, el tipo 'option' es la forma idiomática de manejar valores opcionales
// en lugar de usar null. Esto evita NullReferenceException y hace el código más seguro.

// Definición de funciones que retornan option en lugar de null
let encontrarUsuario (id: int) : string option =
    match id with
    | 1 -> Some "Ana"
    | 2 -> Some "Carlos"
    | 3 -> Some "Beatriz"
    | _ -> None  // En lugar de retornar null

let obtenerEdad (nombre: string) : int option =
    match nombre with
    | "Ana" -> Some 25
    | "Carlos" -> Some 30
    | "Beatriz" -> Some 28
    | _ -> None

// Función que usa pattern matching para manejar Some y None
let mostrarInformacion (usuario: string option) =
    match usuario with
    | Some nombre -> printfn "Usuario encontrado: %s" nombre
    | None -> printfn "Usuario no encontrado"

// Uso de Option.map para transformar valores dentro del option
let obtenerNombreEnMayusculas (usuario: string option) : string option =
    Option.map (fun nombre -> nombre.ToUpper()) usuario

// Uso de Option.defaultValue para proporcionar un valor por defecto
let obtenerNombreOValorPorDefecto (usuario: string option) : string =
    Option.defaultValue "Desconocido" usuario

// Uso de Option.bind para encadenar operaciones que retornan option
let obtenerEdadDelUsuario (id: int) : int option =
    encontrarUsuario id
    |> Option.bind obtenerEdad

// Programa principal
[<EntryPoint>]
let main argv =
    printfn "=== Ejemplo del tipo Option en F# ===\n"
    
    // Ejemplo 1: Buscar usuarios existentes
    printfn "Buscando usuario con ID 1:"
    let usuario1 = encontrarUsuario 1
    mostrarInformacion usuario1
    
    printfn "\nBuscando usuario con ID 999 (no existe):"
    let usuarioInexistente = encontrarUsuario 999
    mostrarInformacion usuarioInexistente
    
    // Ejemplo 2: Transformar valores con Option.map
    printfn "\nTransformando nombre a mayúsculas:"
    let nombreMayus = obtenerNombreEnMayusculas (encontrarUsuario 2)
    match nombreMayus with
    | Some n -> printfn "Nombre en mayúsculas: %s" n
    | None -> printfn "No se pudo transformar"
    
    // Ejemplo 3: Valor por defecto
    printfn "\nUsando valor por defecto:"
    let nombre = obtenerNombreOValorPorDefecto (encontrarUsuario 999)
    printfn "Nombre obtenido: %s" nombre
    
    // Ejemplo 4: Encadenar operaciones con Option.bind
    printfn "\nObteniendo edad del usuario con ID 2:"
    match obtenerEdadDelUsuario 2 with
    | Some edad -> printfn "Edad del usuario: %d" edad
    | None -> printfn "No se pudo obtener la edad"
    
    printfn "\nObteniendo edad del usuario con ID 999:"
    match obtenerEdadDelUsuario 999 with
    | Some edad -> printfn "Edad del usuario: %d" edad
    | None -> printfn "No se pudo obtener la edad (usuario no existe)"
    
    printfn "\n=== Fin del ejemplo ==="
    0
