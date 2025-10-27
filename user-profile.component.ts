import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar"
          (error)="onImageError($event)"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="user-info">
          <h2 class="user-name">{{ user.name }}</h2>
          <p class="user-email">{{ user.email }}</p>
          <p *ngIf="user.location" class="user-location">{{ user.location }}</p>
        </div>
      </div>
      
      <div class="profile-details" *ngIf="user.bio || user.joinDate">
        <div *ngIf="user.bio" class="bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        
        <div *ngIf="user.joinDate" class="join-date">
          <h3>Member since</h3>
          <p>{{ user.joinDate | date:'longDate' }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .user-info {
      flex: 1;
    }
    
    .user-name {
      margin: 0 0 5px 0;
      font-size: 24px;
      color: #333;
    }
    
    .user-email {
      margin: 0 0 5px 0;
      color: #666;
      font-size: 16px;
    }
    
    .user-location {
      margin: 0;
      color: #888;
      font-size: 14px;
    }
    
    .profile-details h3 {
      margin: 15px 0 5px 0;
      color: #555;
      font-size: 18px;
    }
    
    .profile-details p {
      margin: 0 0 15px 0;
      color: #666;
      line-height: 1.5;
    }
    
    .bio, .join-date {
      border-top: 1px solid #eee;
      padding-top: 15px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User = {
    id: 0,
    name: '',
    email: ''
  };
  
  onImageError(event: any) {
    event.target.style.display = 'none';
    // Show default avatar instead
    const defaultAvatar = event.target.parentElement.querySelector('.default-avatar');
    if (defaultAvatar) {
      defaultAvatar.style.display = 'flex';
    }
  }
}