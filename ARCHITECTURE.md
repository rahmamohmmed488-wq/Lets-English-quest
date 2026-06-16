# Let's English Quest - Architecture Documentation

## 📐 System Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    Flutter Mobile App                        │
│              (iOS + Android via Flutter)                     │
└────────────────────────────┬────────────────────────────────┘
                             │
          ┌──────────────────┼──────────────────┐
          │                  │                  │
     ┌────▼────┐       ┌────▼────┐        ┌───▼────┐
     │   UI    │       │Business │        │  Data  │
     │ Screens │       │  Logic  │        │ Models │
     └────┬────┘       └────┬────┘        └───┬────┘
          │                  │                  │
          └──────────────────┼──────────────────┘
                             │
          ┌──────────────────┴──────────────────┐
          │     Repositories & Services         │
          │   (Data Access & Caching)          │
          └──────────────────┬──────────────────┘
                             │
          ┌──────────────────┴──────────────────┐
          │        Firebase Backend             │
          ├──────────────────────────────────────┤
          │ • Firestore (Database)              │
          │ • Authentication                    │
          │ • Cloud Storage                     │
          │ • Cloud Functions                   │
          │ • Analytics                         │
          └──────────────────────────────────────┘
```

## 🎯 Feature-Based Architecture

### 1. **Authentication Feature**
```
features/auth/
├── data/
│   ├── datasources/
│   │   └── firebase_auth_service.dart
│   └── repositories/
│       └── auth_repository.dart
├── domain/
│   ├── entities/
│   └── usecases/
│       ├── login_usecase.dart
│       ├── signup_usecase.dart
│       └── logout_usecase.dart
└── presentation/
    ├── providers/
    │   └── auth_provider.dart
    ├── screens/
    │   ├── login_screen.dart
    │   ├── signup_screen.dart
    │   └── onboarding_screen.dart
    └── widgets/
```

### 2. **Missions Feature**
```
features/missions/
├── data/
│   ├── datasources/
│   │   └── missions_firebase_service.dart
│   └── repositories/
│       └── missions_repository.dart
├── domain/
│   └── entities/
│       └── mission_entity.dart
└── presentation/
    ├── providers/
    │   └── missions_provider.dart
    ├── screens/
    │   ├── missions_screen.dart
    │   ├── mission_detail_screen.dart
    │   └── mission_complete_screen.dart
    └── widgets/
        ├── mission_card.dart
        ├── xp_reward_display.dart
        └── mission_progress.dart
```

### 3. **Leaderboard Feature**
```
features/leaderboard/
├── data/
│   ├── datasources/
│   │   └── leaderboard_firebase_service.dart
│   └── repositories/
│       └── leaderboard_repository.dart
├── domain/
│   └── entities/
│       └── leaderboard_entry_entity.dart
└── presentation/
    ├── providers/
    │   └── leaderboard_provider.dart
    ├── screens/
    │   └── leaderboard_screen.dart
    └── widgets/
        ├── leaderboard_entry_card.dart
        └── rank_badge.dart
```

### 4. **Profile & XP System**
```
features/profile/
├── data/
│   ├── datasources/
│   │   └── user_firebase_service.dart
│   └── repositories/
│       └── user_repository.dart
├── domain/
│   └── entities/
│       └── user_entity.dart
└── presentation/
    ├── providers/
    │   └── user_provider.dart
    ├── screens/
    │   └── profile_screen.dart
    └── widgets/
        ├── xp_progress_bar.dart
        ├── level_display.dart
        ├── streak_widget.dart
        └── stats_card.dart
```

### 5. **Rewards Feature**
```
features/rewards/
├── data/
│   ├── datasources/
│   │   └── rewards_firebase_service.dart
│   └── repositories/
│       └── rewards_repository.dart
├── domain/
│   └── entities/
│       └── reward_entity.dart
└── presentation/
    ├── providers/
    │   └── rewards_provider.dart
    ├── screens/
    │   └── rewards_screen.dart
    └── widgets/
        ├── reward_card.dart
        └── unlock_animation.dart
```

## 🗂️ Shared Layer

```
shared/
├── repositories/           # Base repository classes
│   └── base_repository.dart
├── services/
│   ├── firebase_service.dart
│   ├── storage_service.dart
│   ├── analytics_service.dart
│   └── audio_service.dart
├── widgets/
│   ├── custom_button.dart
│   ├── custom_app_bar.dart
│   ├── empty_state.dart
│   └── loading_widget.dart
├── extensions/
│   ├── context_extensions.dart
│   ├── string_extensions.dart
│   └── date_extensions.dart
└── utils/
    ├── validators.dart
    ├── formatters.dart
    └── helpers.dart
```

## 🔄 Data Flow

### User Task Completion Flow
```
User completes Mission
         ↓
Mission Provider updates state
         ↓
Repository calls Firebase Service
         ↓
Firebase updates:
  • User XP
  • Mission status
  • Streak count
  • Level progression
         ↓
Cloud Function triggers:
  • Update leaderboard
  • Check for rewards unlock
  • Send notifications
         ↓
UI updates with new state
         ↓
Animation: XP reward display
```

## 🔐 Firebase Security Rules

### Firestore Security
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /missions/{missionId} {
      allow read: if request.auth != null;
      allow write: if false;
    }
    match /leaderboard/{entry} {
      allow read: if request.auth != null;
      allow write: if false;
    }
  }
}
```

## 📊 Firestore Database Structure

```
users/
├── {userId}
│   ├── uid: string
│   ├── email: string
│   ├── displayName: string
│   ├── profileImage: string
│   ├── totalXP: number
│   ├── currentStreak: number
│   ├── longestStreak: number
│   ├── lastLoginDate: timestamp
│   ├── currentLevel: string
│   ├── currentCity: number
│   ├── unlockedRewards: array
│   ├── createdAt: timestamp
│   └── updatedAt: timestamp

missions/
├── {missionId}
│   ├── type: string (vocabulary|speaking|reading|listening|dailyChallenge)
│   ├── title: string
│   ├── description: string
│   ├── xpReward: number
│   ├── dueDate: timestamp
│   ├── difficulty: string
│   └── content: string

leaderboard/
├── {userId}
│   ├── uid: string
│   ├── displayName: string
│   ├── totalXP: number
│   ├── rank: number
│   ├── currentLevel: string
│   ├── currentStreak: number
│   └── missionsCompleted: number

userProgress/
├── {userId}
│   ├── {date}
│   │   ├── completedMissions: array
│   │   ├── totalXPEarned: number
│   │   └── streakMaintained: boolean
```

## 🔌 State Management with Riverpod

```dart
// Example: User Provider
final userProvider = StateNotifierProvider<UserNotifier, UserState>((ref) {
  return UserNotifier(ref.watch(userRepositoryProvider));
});

// Example: Missions Provider
final dailyMissionsProvider = FutureProvider<List<Mission>>((ref) async {
  final repo = ref.watch(missionsRepositoryProvider);
  return repo.getDailyMissions();
});

// Example: Leaderboard Provider
final leaderboardProvider = FutureProvider<List<LeaderboardEntry>>((ref) async {
  final repo = ref.watch(leaderboardRepositoryProvider);
  return repo.getTopPlayers(limit: 100);
});
```

## 🚀 Deployment Strategy

### Android
- Google Play Store Distribution
- Target Android 12+
- Signing with debug/release keys

### iOS
- Apple App Store Distribution
- Target iOS 13+
- Code Signing with certificates

### Firebase Deployment
- Firestore database setup
- Authentication methods: Email/Password, Google Sign-In
- Cloud Functions for backend logic
- Storage for user avatars and audio

## 📈 Performance Optimization

1. **Lazy Loading**: Missions and leaderboard loaded on demand
2. **Caching**: Local caching with Hive for offline access
3. **Image Optimization**: Compressed images and lazy loading
4. **Query Optimization**: Indexed Firestore queries
5. **Code Splitting**: Feature-based code splitting in Flutter

## 🔒 Security Considerations

1. **Authentication**: Firebase Auth with session management
2. **Data Validation**: Input validation on client and server
3. **Network Security**: HTTPS only, SSL pinning
4. **Data Privacy**: GDPR compliant, data retention policies
5. **API Rate Limiting**: Cloud Functions with rate limiting

---

**Last Updated**: June 2026
