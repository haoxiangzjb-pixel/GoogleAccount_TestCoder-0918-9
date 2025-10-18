import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar" alt="{{userProfile.name}}" class="avatar">
        <h1>{{userProfile.name}}</h1>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <strong>Email:</strong> {{userProfile.email}}
        </div>
        <div class="detail-item">
          <strong>Phone:</strong> {{userProfile.phone}}
        </div>
        <div class="detail-item">
          <strong>Address:</strong> {{userProfile.address}}
        </div>
        <div class="detail-item">
          <strong>Member Since:</strong> {{userProfile.joinDate | date}}
        </div>
        <div class="detail-item bio">
          <strong>Bio:</strong>
          <p>{{userProfile.bio}}</p>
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
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .bio p {
      margin-top: 5px;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '(555) 123-4567',
    address: '123 Main St, New York, NY',
    bio: 'Software developer with 5 years of experience specializing in web technologies. Passionate about creating user-friendly applications.',
    avatar: 'https://via.placeholder.com/100',
    joinDate: new Date('2022-01-15')
  };

  constructor() { }

  ngOnInit(): void {
  }
}