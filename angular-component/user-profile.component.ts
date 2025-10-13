import { Component } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  avatar: string;
  bio: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <img [src]="user.avatar" [alt]="'Avatar of ' + user.name" class="avatar">
      <h1>{{ user.name }}</h1>
      <p class="email">{{ user.email }}</p>
      <p class="bio">{{ user.bio }}</p>
    </div>
  `,
  styles: [`
    .profile-container {
      text-align: center;
      padding: 20px;
      border: 1px solid #ccc;
      border-radius: 8px;
      max-width: 400px;
      margin: 20px auto;
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
    h1 {
      margin: 10px 0 5px 0;
    }
    .email {
      color: #666;
      font-style: italic;
    }
    .bio {
      margin-top: 15px;
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  user: User = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/100',
    bio: 'Software developer passionate about Angular and TypeScript.'
  };
}