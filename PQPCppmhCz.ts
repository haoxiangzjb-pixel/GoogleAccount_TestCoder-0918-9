import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container" *ngIf="user">
      <h2>User Profile</h2>
      <div class="profile-card">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <label>ID:</label>
            <span>{{ user.id }}</span>
          </div>
          
          <div class="detail-item">
            <label>Name:</label>
            <span>{{ user.name }}</span>
          </div>
          
          <div class="detail-item">
            <label>Email:</label>
            <a [href]="'mailto:' + user.email">{{ user.email }}</a>
          </div>
          
          <div class="detail-item">
            <label>Username:</label>
            <span>{{ user.username }}</span>
          </div>
          
          <div class="detail-item">
            <label>Phone:</label>
            <a [href]="'tel:' + user.phone">{{ user.phone }}</a>
          </div>
          
          <div class="detail-item">
            <label>Website:</label>
            <a [href]="'http://' + user.website" target="_blank">{{ user.website }}</a>
          </div>
          
          <div class="address-section" *ngIf="user.address">
            <h4>Address</h4>
            <div class="detail-item">
              <label>Street:</label>
              <span>{{ user.address.street }}</span>
            </div>
            
            <div class="detail-item">
              <label>Suite:</label>
              <span>{{ user.address.suite }}</span>
            </div>
            
            <div class="detail-item">
              <label>City:</label>
              <span>{{ user.address.city }}</span>
            </div>
            
            <div class="detail-item">
              <label>Zipcode:</label>
              <span>{{ user.address.zipcode }}</span>
            </div>
            
            <div class="geo-section" *ngIf="user.address.geo">
              <h5>Coordinates</h5>
              <div class="detail-item">
                <label>Latitude:</label>
                <span>{{ user.address.geo.lat }}</span>
              </div>
              
              <div class="detail-item">
                <label>Longitude:</label>
                <span>{{ user.address.geo.lng }}</span>
              </div>
            </div>
          </div>
          
          <div class="company-section" *ngIf="user.company">
            <h4>Company</h4>
            <div class="detail-item">
              <label>Name:</label>
              <span>{{ user.company.name }}</span>
            </div>
            
            <div class="detail-item" *ngIf="user.company.catchPhrase">
              <label>Catch Phrase:</label>
              <span>{{ user.company.catchPhrase }}</span>
            </div>
            
            <div class="detail-item" *ngIf="user.company.bs">
              <label>Business:</label>
              <span>{{ user.company.bs }}</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      background-color: #f9f9f9;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-header h3 {
      margin: 0;
      color: #333;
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
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 5px;
      border-bottom: 1px dashed #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      color: #555;
    }
    
    .detail-item span, .detail-item a {
      flex: 1;
      color: #333;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin-top: 0;
      color: #444;
    }
    
    .geo-section {
      margin-left: 20px;
      padding-left: 15px;
      border-left: 1px solid #ccc;
    }
    
    .geo-section h5 {
      margin-top: 0;
      color: #666;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}