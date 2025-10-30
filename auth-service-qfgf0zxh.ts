import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() { }

  login(username: string, password: string): Observable<boolean> {
    // Simulación de autenticación
    const isValidCredentials = username === 'admin' && password === 'password';
    
    if (isValidCredentials) {
      this.isAuthenticatedSubject.next(true);
      localStorage.setItem('isAuthenticated', 'true');
      return new Observable(observer => observer.next(true));
    } else {
      return new Observable(observer => observer.next(false));
    }
  }

  logout(): void {
    this.isAuthenticatedSubject.next(false);
    localStorage.removeItem('isAuthenticated');
  }

  checkAuthStatus(): boolean {
    const authStatus = localStorage.getItem('isAuthenticated') === 'true';
    this.isAuthenticatedSubject.next(authStatus);
    return authStatus;
  }
}