import Foundation

/// Protocolo que define las capacidades básicas de un dispositivo conectable
protocol ConnectableDevice {
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Intenta conectar el dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible para conexión
    /// - Returns: `true` si el dispositivo está disponible, `false` en caso contrario
    func isAvailable() -> Bool
}

/// Ejemplo de implementación del protocolo
class ExampleDevice: ConnectableDevice {
    let name: String
    private(set) var isConnected: Bool = false
    private let maxConnectionAttempts = 3
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        // Simulación de proceso de conexión
        if isAvailable() {
            print("Conectando al dispositivo \(name)...")
            // Aquí iría la lógica real de conexión
            isConnected = true
            return true
        }
        return false
    }
    
    func disconnect() -> Bool {
        print("Desconectando del dispositivo \(name)...")
        isConnected = false
        return true
    }
    
    func isAvailable() -> Bool {
        // Simulación de verificación de disponibilidad
        return !isConnected // Disponible si no está conectado actualmente
    }
}