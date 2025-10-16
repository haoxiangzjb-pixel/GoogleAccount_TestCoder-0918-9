import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile" *ngIf="user">
      <h2>User Profile</h2>
      <div class="profile-card">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        <div class="profile-details">
          <div class="detail-item">
            <strong>Name:</strong> {{ user.name }}
          </div>
          <div class="detail-item">
            <strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a>
          </div>
          <div class="detail-item">
            <strong>Username:</strong> {{ user.username }}
          </div>
          <div class="detail-item">
            <strong>Phone:</strong> <a href="tel:{{ user.phone }}">{{ user.phone }}</a>
          </div>
          <div class="detail-item">
            <strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a>
          </div>
          <div class="detail-item" *ngIf="user.address">
            <strong>Address:</strong>
            <div>{{ user.address.street }}, {{ user.address.suite }}</div>
            <div>{{ user.address.city }}, {{ user.address.zipcode }}</div>
          </div>
          <div class="detail-item" *ngIf="user.company">
            <strong>Company:</strong> {{ user.company.name }}
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      border-bottom: 1px solid #eee;
      padding-bottom: 15px;
      margin-bottom: 15px;
    }
    
    .username {
      color: #666;
      font-style: italic;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding: 5px 0;
    }
    
    .detail-item strong {
      display: inline-block;
      width: 100px;
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | null = null;
}