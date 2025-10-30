/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Código de estado HTTP
   */
  statusCode: number;
  
  /**
   * Mensaje descriptivo de la respuesta
   */
  message: string;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Posibles errores en la respuesta
   */
  errors?: string[];
  
  /**
   * Timestamp de cuando se generó la respuesta
   */
  timestamp?: string;
};

// Ejemplo de uso:
// const exampleResponse: ApiResponse<User> = {
//   success: true,
//   statusCode: 200,
//   message: "Usuario obtenido exitosamente",
//   data: { id: 1, name: "John Doe" }
// };

export type { ApiResponse };