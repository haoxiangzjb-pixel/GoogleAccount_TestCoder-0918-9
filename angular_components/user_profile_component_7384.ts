import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  company: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
  address: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <div class="profile-header">
        <h2>User Profile</h2>
      </div>
      
      <div class="profile-card" *ngIf="userProfile">
        <div class="profile-info">
          <h3>{{ userProfile.name }}</h3>
          <p><strong>ID:</strong> {{ userProfile.id }}</p>
          <p><strong>Email:</strong> <a href="mailto:{{ userProfile.email }}">{{ userProfile.email }}</a></p>
          <p><strong>Phone:</strong> {{ userProfile.phone }}</p>
          <p><strong>Website:</strong> <a href="http://{{ userProfile.website }}" target="_blank">{{ userProfile.website }}</a></p>
          
          <div class="address-section">
            <h4>Address</h4>
            <p>{{ userProfile.address.street }}, {{ userProfile.address.suite }}</p>
            <p>{{ userProfile.address.city }}, {{ userProfile.address.zipcode }}</p>
            <p><strong>Coordinates:</strong> ({{ userProfile.address.geo.lat }}, {{ userProfile.address.geo.lng }})</p>
          </div>
          
          <div class="company-section">
            <h4>Company</h4>
            <p><strong>Name:</strong> {{ userProfile.company.name }}</p>
            <p><strong>Catch Phrase:</strong> {{ userProfile.company.catchPhrase }}</p>
            <p><strong>BS:</strong> {{ userProfile.company.bs }}</p>
          </div>
        </div>
      </div>
      
      <div *ngIf="!userProfile" class="loading">
        Loading user profile...
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-info h3 {
      color: #333;
      margin-top: 0;
    }
    
    .profile-info p {
      margin: 8px 0;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .loading {
      text-align: center;
      padding: 20px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile | null = null;

  ngOnInit(): void {
    // In a real application, this would come from a service
    this.userProfile = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      phone: '+1-234-567-8900',
      website: 'johndoe.com',
      company: {
        name: 'Example Corp',
        catchPhrase: 'Innovative solutions for modern problems',
        bs: 'synergize scalable web services'
      },
      address: {
        street: '123 Main St',
        suite: 'Apt 4B',
        city: 'New York',
        zipcode: '10001',
        geo: {
          lat: '40.7128',
          lng: '-74.0060'
        }
      }
    };
  }
}