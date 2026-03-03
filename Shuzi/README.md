# Shuzi — Learn with Proverbs and Play

Shuzi is a SwiftUI learning app that guides users from a motivational proverb into an engaging, game-based learning experience. It blends bite-sized wisdom with interactive practice, using a clean, modern interface that scales from iPhone to iPad (and is designed with future platforms like visionOS in mind).

## Summary

- StartupView presents a welcoming title section and a dynamic proverb card that loads asynchronously.
- Users can tap a prominent "Start Learning" button to navigate into the game flow.
- The app uses a typed NavigationStack with a `Destination` enum to manage screens.
- View state and async work are handled by `StartupViewModel`, which fetches proverb content and exposes loading state.
- The UI adapts to device size classes to provide an iPad-optimized experience.
- Optional text-to-speech hooks (via `SpeechManager`) can read the Chinese proverb and its English translation.

## Key Features

- Daily proverb card with loading state
- Smooth navigation to a game-based learning screen
- Reusable components (e.g., `GradientButton`, `ProberbViewCard`)
- Size-class–aware layout for iPhone and iPad
- Modern SwiftUI patterns with `NavigationStack`

## Architecture Overview

- SwiftUI for UI and navigation
- `StartupViewModel` for async fetching and state
- `NavigationStack` with typed destinations for routing
- Environment-driven responsiveness using size classes:

```swift
@Environment(\.horizontalSizeClass) var horizontalSizeClass
@Environment(\.verticalSizeClass) var verticalSizeClass

var isIPad: Bool {
    horizontalSizeClass == .regular && verticalSizeClass == .regular
}
