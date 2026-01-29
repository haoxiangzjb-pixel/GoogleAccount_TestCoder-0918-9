import { Component, OnInit } from '@angular/core';

interface UserProfile {
  name: string;
  email: string;
  avatar: string;
  role: string;
  bio: string;
  followers: number;
  following: number;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name"
          class="avatar"
        >
        <h1>{{ user.name }}</h1>
        <p class="role">{{ user.role }}</p>
      </div>

      <div class="profile-details">
        <div class="stat-item">
          <span class="stat-value">{{ user.followers }}</span>
          <span class="stat-label">Followers</span>
        </div>
        <div class="stat-item">
          <span class="stat-value">{{ user.following }}</span>
          <span class="stat-label">Following</span>
        </div>
      </div>

      <div class="profile-bio">
        <h2>About</h2>
        <p>{{ user.bio }}</p>
      </div>

      <div class="profile-contact">
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Member since:</strong> {{ user.joinDate | date:'mediumDate' }}</p>
      </div>

      <div class="profile-actions">
        <button (click)="followUser()" class="btn-primary">
          Follow
        </button>
        <button (click)="sendMessage()" class="btn-secondary">
          Message
        </button>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 0 auto;
      padding: 20px;
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }

    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }

    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }

    .role {
      color: #666;
      margin: 5px 0;
    }

    .profile-details {
      display: flex;
      justify-content: space-around;
      border-top: 1px solid #eee;
      border-bottom: 1px solid #eee;
      padding: 15px 0;
      margin-bottom: 20px;
    }

    .stat-item {
      text-align: center;
    }

    .stat-value {
      font-size: 24px;
      font-weight: bold;
      color: #333;
    }

    .stat-label {
      font-size: 12px;
      color: #666;
    }

    .profile-bio {
      margin-bottom: 20px;
    }

    .profile-bio h2 {
      margin-top: 0;
      font-size: 18px;
    }

    .profile-bio p {
      color: #333;
      line-height: 1.5;
    }

    .profile-contact {
      background: #f5f5f5;
      padding: 15px;
      border-radius: 4px;
      margin-bottom: 20px;
    }

    .profile-contact p {
      margin: 5px 0;
      color: #333;
    }

    .profile-actions {
      display: flex;
      gap: 10px;
    }

    .btn-primary {
      flex: 1;
      padding: 10px 20px;
      background: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }

    .btn-primary:hover {
      background: #0056b3;
    }

    .btn-secondary {
      flex: 1;
      padding: 10px 20px;
      background: #6c757d;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }

    .btn-secondary:hover {
      background: #545b62;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/150',
    role: 'Software Engineer',
    bio: 'Passionate developer with experience in building web applications. Love coding, coffee, and open source.',
    followers: 150,
    following: 75,
    joinDate: new Date('2024-01-15')
  };

  constructor() {}

  ngOnInit(): void {
    // Initialize any data or subscriptions here
  }

  followUser(): void {
    console.log('User followed:', this.user.name);
    // Add follow logic here
  }

  sendMessage(): void {
    console.log('Message sent to:', this.user.email);
    // Add message logic here
  }
}
