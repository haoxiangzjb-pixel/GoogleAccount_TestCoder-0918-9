import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  address?: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="user.avatar || 'https://via.placeholder.com/150'" 
             alt="{{user.firstName}} {{user.lastName}}" 
             class="profile-avatar">
        <div class="profile-basic-info">
          <h1>{{user.firstName}} {{user.lastName}}</h1>
          <p class="profile-email">{{user.email}}</p>
          <p class="profile-join-date">Member since: {{user.joinDate | date:'mediumDate'}}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <strong>Phone:</strong> 
          <span>{{user.phone || 'Not provided'}}</span>
        </div>
        <div class="detail-item">
          <strong>Address:</strong> 
          <span>{{user.address || 'Not provided'}}</span>
        </div>
        <div class="detail-item">
          <strong>Bio:</strong> 
          <span>{{user.bio || 'No bio available'}}</span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .profile-basic-info h1 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .profile-email {
      color: #666;
      margin: 5px 0;
    }
    
    .profile-join-date {
      color: #888;
      font-size: 0.9em;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      padding: 8px 0;
    }
    
    .detail-item strong {
      width: 100px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}