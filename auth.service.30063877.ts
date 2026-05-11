import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: string;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService30063877 {
  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  private currentUserSubject = new BehaviorSubject<User | null>(null);

  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    this.checkAuthStatus();
  }

  /**
   * Verifica el estado de autenticación al inicializar el servicio
   */
  private checkAuthStatus(): void {
    const token = localStorage.getItem('auth_token');
    const user = localStorage.getItem('current_user');

    if (token && user) {
      this.isAuthenticatedSubject.next(true);
      this.currentUserSubject.next(JSON.parse(user));
    } else {
      this.isAuthenticatedSubject.next(false);
      this.currentUserSubject.next(null);
    }
  }

  /**
   * Inicia sesión con credenciales
   * @param username - Nombre de usuario
   * @param password - Contraseña
   * @returns Observable que indica si el login fue exitoso
   */
  login(username: string, password: string): Observable<boolean> {
    return new Observable<boolean>((observer) => {
      // Simulación de llamada a API de autenticación
      // En producción, reemplazar con una llamada HTTP real
      setTimeout(() => {
        if (username && password) {
          const token = this.generateToken();
          const user: User = {
            id: '1',
            username: username,
            email: `${username}@example.com`
          };

          localStorage.setItem('auth_token', token);
          localStorage.setItem('current_user', JSON.stringify(user));

          this.isAuthenticatedSubject.next(true);
          this.currentUserSubject.next(user);

          observer.next(true);
          observer.complete();
        } else {
          observer.next(false);
          observer.complete();
        }
      }, 500);
    });
  }

  /**
   * Cierra la sesión del usuario actual
   */
  logout(): void {
    localStorage.removeItem('auth_token');
    localStorage.removeItem('current_user');

    this.isAuthenticatedSubject.next(false);
    this.currentUserSubject.next(null);
  }

  /**
   * Obtiene el token de autenticación actual
   * @returns El token o null si no está autenticado
   */
  getToken(): string | null {
    return localStorage.getItem('auth_token');
  }

  /**
   * Verifica si el usuario está autenticado
   * @returns true si está autenticado, false en caso contrario
   */
  isAuthenticated(): boolean {
    return this.isAuthenticatedSubject.getValue();
  }

  /**
   * Obtiene el usuario actual
   * @returns El usuario actual o null si no hay usuario autenticado
   */
  getCurrentUser(): User | null {
    return this.currentUserSubject.getValue();
  }

  /**
   * Genera un token aleatorio para la sesión
   * @returns Un string que representa el token
   */
  private generateToken(): string {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let token = '';
    for (let i = 0; i < 64; i++) {
      token += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return token;
  }
}
