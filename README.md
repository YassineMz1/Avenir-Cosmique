# Avenir Cosmique - Flutter App

A Flutter mobile application for Avenir Cosmique, featuring complete authentication system and responsive design.

## Features

### Authentication System
- **Sign Up**: Complete registration with all required fields
  - Prénom (First Name)
  - Genre (Gender: Homme/Femme)
  - Date de naissance (Birth Date)
  - Email
  - Mot de passe (Password)
  - Confirmation du mot de passe (Password Confirmation)

- **Login**: Secure authentication with email and password
- **Token Management**: JWT token storage and management
- **Auto-login**: Persistent session management

### UI/UX Features
- **Responsive Design**: Images and layouts adapt to different screen sizes
- **Modern UI**: Dark theme with gradient backgrounds
- **Hero Carousel**: Interactive image carousel with navigation
- **Responsive Images**: Using `cached_network_image` for optimal performance
- **Form Validation**: Real-time validation with user-friendly error messages

### Backend Integration
- **NestJS API**: Full integration with your existing backend
- **RESTful API**: HTTP requests for authentication
- **Error Handling**: Comprehensive error management
- **Data Models**: Properly structured models matching backend schemas

## Project Structure

```
lib/
├── models/
│   ├── user.dart              # User model (email, password)
│   ├── profile.dart           # Profile model (user details)
│   ├── tracking.dart          # Tracking model (user activity)
│   ├── auth_response.dart     # Login response model
│   └── signup_response.dart   # Signup response model
├── services/
│   └── auth_service.dart      # Authentication service
├── screens/
│   ├── login_screen.dart      # Login screen
│   ├── signup_screen.dart     # Signup screen
│   └── home_screen.dart       # Home screen with carousel
└── main.dart                  # App entry point
```

## Backend Integration

The app is designed to work with your NestJS backend structure:

### User Schema
- **User**: Contains email and password
- **Profile**: Contains user details (prenom, genre, dateNaissance, etc.)
- **Tracking**: Contains user activity tracking

### API Endpoints
- `POST /user/add` - User registration
- `POST /user/login` - User authentication
- `POST /user/logout` - User logout

## Setup Instructions

### Prerequisites
- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code
- Your NestJS backend running on `localhost:3000`

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd avenir_cosmique_front
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure backend URL**
   - Open `lib/services/auth_service.dart`
   - Update the `baseUrl` constant to match your backend URL
   ```dart
   static const String baseUrl = 'http://your-backend-url:3000';
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Dependencies

### Core Dependencies
- `flutter`: Flutter framework
- `http`: HTTP requests for API calls
- `shared_preferences`: Local storage for tokens
- `intl`: Date formatting and localization
- `cached_network_image`: Responsive image loading
- `form_validator`: Form validation

### Development Dependencies
- `flutter_test`: Testing framework
- `flutter_lints`: Code linting

## Responsive Design

The app features responsive design with:

- **Flexible Images**: Images scale properly on different screen sizes
- **Adaptive Layouts**: UI elements adjust to screen dimensions
- **Touch-Friendly**: Optimized for mobile interaction
- **Cross-Platform**: Works on both Android and iOS

## Authentication Flow

1. **App Launch**: Checks for existing authentication token
2. **Login Screen**: User enters email and password
3. **Signup Screen**: New users can create accounts
4. **Token Storage**: JWT tokens stored securely in local storage
5. **Auto-login**: App remembers user sessions
6. **Logout**: Clears tokens and redirects to login

## Customization

### Images
- Replace sample images in `home_screen.dart` with your actual image URLs
- Images are loaded using `cached_network_image` for optimal performance
- All images are responsive and scale properly

### Styling
- Dark theme with gradient backgrounds
- Custom color scheme matching your brand
- Modern Material Design components

### Backend Configuration
- Update API endpoints in `auth_service.dart`
- Modify request/response models as needed
- Add additional API calls for other features

## Testing

Run tests with:
```bash
flutter test
```

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Troubleshooting

### Common Issues

1. **Backend Connection Error**
   - Ensure your NestJS backend is running
   - Check the `baseUrl` in `auth_service.dart`
   - Verify network connectivity

2. **Image Loading Issues**
   - Check image URLs are accessible
   - Verify internet connectivity
   - Check image format compatibility

3. **Build Errors**
   - Run `flutter clean` and `flutter pub get`
   - Check Flutter and Dart versions
   - Verify all dependencies are compatible

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support and questions, please contact the development team.
