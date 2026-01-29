import { Component, OnInit } from '@angular/core';

interface UserProfile {
  name: string;
  email: string;
  avatar: string;
  role: string;
  bio: string;
  createdAt: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img *ngIf="user.avatar" [src]="user.avatar" alt="Avatar" class="avatar">
        <h1>{{ user.name }}</h1>
        <p class="role">{{ user.role }}</p>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <span class="label">Email</span>
          <span class="value">{{ user.email }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.bio">
          <span class="label">Bio</span>
          <p class="value">{{ user.bio }}</p>
        </div>
        
        <div class="detail-item">
          <span class="label">Member Since</span>
          <span class="value">{{ user.createdAt | date:'longDate' }}</span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      padding: 20px;
      background: #f5f5f5;
      border-radius: 8px;
      max-width: 500px;
      margin: 0 auto;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 30px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }
    
    h1 {
      margin: 0;
      font-size: 24px;
      color: #333;
    }
    
    .role {
      color: #666;
      margin: 5px 0 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
      gap: 15px;
    }
    
    .detail-item {
      display: flex;
      flex-direction: column;
      padding: 15px;
      background: white;
      border-radius: 6px;
      box-shadow: 0 1px 3px rgba(0,0,0,0.1);
    }
    
    .label {
      font-weight: 600;
      color: #555;
      margin-bottom: 5px;
    }
    
    .value {
      color: #333;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/150',
    role: 'Software Engineer',
    bio: 'Full-stack developer passionate about building great software.',
    createdAt: new Date('2024-01-15')
  };

  constructor() {}

  ngOnInit(): void {
    // Initialize any services or additional setup if needed
  }
}
