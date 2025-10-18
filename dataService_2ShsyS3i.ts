import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request
   */
  get<T>(endpoint: string, params?: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    let httpParams = new HttpParams();
    if (params) {
      Object.keys(params).forEach(key => {
        httpParams = httpParams.set(key, params[key]);
      });
    }

    return this.http.get<T>(url, { params: httpParams }).pipe(
      retry(1),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * POST request
   */
  post<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = this.getHeaders();

    return this.http.post<T>(url, body, { headers }).pipe(
      retry(1),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * PUT request
   */
  put<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = this.getHeaders();

    return this.http.put<T>(url, body, { headers }).pipe(
      retry(1),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * DELETE request
   */
  delete<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = this.getHeaders();

    return this.http.delete<T>(url, { headers }).pipe(
      retry(1),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * Set default headers
   */
  private getHeaders(): HttpHeaders {
    let headers = new HttpHeaders();
    headers = headers.set('Content-Type', 'application/json');
    // Add any other default headers here (e.g., authorization)
    // headers = headers.set('Authorization', `Bearer ${token}`);
    
    return headers;
  }

  /**
   * Handle HTTP errors
   */
  private handleError(error: any) {
    let errorMessage = '';
    
    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    
    console.error(errorMessage);
    return throwError(() => errorMessage);
  }
}