# Aura Music

A music streaming application consisting of:
- **Backend**: Python/FastAPI service that interfaces with YouTube Music API
- **Frontend**: Flutter mobile app that consumes the backend API to display and play music

## Table of Contents
- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [Development](#development)
- [Testing](#testing)
- [CI/CD](#cicd)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

## Overview
Aura Music provides a seamless music streaming experience by leveraging YouTube's vast music library. The backend handles API communication with YouTube Music and audio streaming, while the frontend provides an intuitive user interface for discovering and playing music.

## Features
- Trending music discovery
- Music search functionality
- Audio streaming via temporary file download approach
- Beautiful dark-themed UI with frosted glass mini-player
- Cross-platform support (iOS, Android, Web, macOS, Linux, Windows)
- Pull-to-refresh for trending music
- Background audio cleanup to prevent storage accumulation

## Architecture

### Backend Architecture
- **Framework**: FastAPI with Uvicorn server
- **Key Files**:
  - `backend/main.py`: Main application file containing all API routes
- **External Services**:
  - YouTube Music API (via `ytmusicapi` package)
  - YouTube download (via `yt-dlp` package)
- **Middleware**: CORS configured to allow all origins
- **Audio Streaming**: Uses temporary file download approach to bypass browser restrictions
- **Resource Management**: BackgroundTasks for automatic cleanup of temporary files

### Frontend Architecture
- **Framework**: Flutter with Material Design
- **State Management**: StatefulWidget with setState() for simple state updates
- **Key Files**:
  - `frontend/lib/main.dart`: Entry point containing app structure and UI
  - `AuraMusicApp`: Root widget configuring theme and routes
  - `DiscoverScreen`: Main screen showing trending music with pull-to-refresh pattern
- **UI Components**:
  - Custom AppBar with gradient background
  - SliverList for efficient scrolling of music tracks
  - Frosted glass mini-player at bottom for playback controls
- **Networking**: Uses Dart's `http` package to communicate with backend API
- **JSON Parsing**: Converts backend responses to Dart objects for UI display

## Getting Started

### Prerequisites
- Python 3.9+
- Flutter 3.0+
- Git

### Backend Setup
1. Navigate to the backend directory:
   ```bash
   cd aura_music/backend
   ```
2. Install Python dependencies:
   ```bash
   pip install fastapi uvicorn ytmusicapi yt-dlp
   ```
3. Start the development server:
   ```bash
   python main.py
   ```
4. The backend will run on http://127.0.0.1:8000

### Frontend Setup
1. Navigate to the frontend directory:
   ```bash
   cd aura_music/frontend
   ```
2. Get Flutter dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```
4. Supported platforms: iOS, Android, Web, macOS, Linux, Windows

### Web Specific Instructions
For Chrome/Web development:
```bash
flutter run -d chrome --web-port=8080
```
Hot reload: Press 'r' in the terminal where flutter run is executing
Hot restart: Press 'R' in the terminal where flutter run is executing

## Development

### Backend Development
- To modify backend API: Edit `aura_music/backend/main.py`
- To update Python dependencies: Modify imports directly or use pip with requirements.txt
- Backend logs: Visible in terminal where `python main.py` is running

### Frontend Development
- To modify frontend UI: Edit `aura_music/frontend/lib/main.dart`
- To add new frontend screens: Create new widgets in the lib directory
- To update Flutter dependencies: Modify `pubspec.yaml` and run `flutter pub get`
- Frontend logs: Visible in terminal where `flutter run` is executing

## Testing

### Backend Testing
Currently, backend testing is done manually via API endpoints:
- Trending: `GET http://127.0.0.1:8000/trending`
- Search: `GET http://127.0.0.1:8000/search?q=query`
- Stream: `GET http://127.0.0.1:8000/stream/{video_id}`

### Frontend Testing
- Located in `aura_music/frontend/test/` directory
- Run frontend tests: `cd aura_music/frontend && flutter test`
- Current tests cover basic widget rendering and loading states

## CI/CD

This project uses GitHub Actions for continuous integration and deployment.

### Workflows
- **CI Pipeline** (`.github/workflows/ci.yml`): Runs on every push and pull request to main branch
  - Sets up Python 3.9 and Flutter 3.7.0
  - Installs backend and frontend dependencies
  - Runs frontend tests
  - Builds frontend web for production
  - Performs backend smoke test (starts server and checks endpoints)

### How it works
1. On push/pull request to main, the CI workflow starts
2. Backend dependencies are installed using pip
3. Frontend dependencies are installed using flutter pub get
4. Frontend tests are executed to ensure UI components work correctly
5. Frontend is built for web production release
6. Backend server is started and tested with a smoke test to verify API endpoints respond correctly

The CI pipeline helps catch issues early and ensures that the application remains in a working state.

## Troubleshooting

### Common Issues

#### Backend Issues
- **Server not starting**: Ensure port 8000 is free and Python dependencies are installed
- **Audio streaming fails**: Check that yt-dlp can access YouTube and the video ID is valid
- **High memory usage**: Temporary files are cleaned up via BackgroundTasks, but manual cleanup may be needed if server crashes

#### Frontend Issues
- **App not connecting to backend**: Ensure backend is running on http://127.0.0.1:8000
- **Audio not playing**: Check audio permissions and internet connectivity
- **White screen on web**: May require manual connection to Flutter devtools debugger
- **Performance issues**: Consider reducing image quality or limiting track count in development

#### Network Issues
- Verify that frontend can reach backend: `curl http://127.0.0.1:8000/trending`
- Check firewall settings if deploying to devices
- For web CORS issues: The backend already allows all origins

### Known Limitations
1. No authentication implemented - all API endpoints are public
2. Audio streaming uses temporary file approach which may have slight delay
3. YouTube API changes may break functionality (mitigated by defensive parsing)
4. Web audio playback requires user interaction to start (browser policy)

## Contributing

We welcome contributions to improve Aura Music! Please follow these guidelines:

### How to Contribute
1. Fork the repository
2. Create a new branch for your feature or bug fix
3. Make your changes
4. Ensure tests pass (if applicable)
5. Submit a pull request with a clear description of your changes

### Code Style
- **Python**: Follow PEP 8 guidelines
- **Dart/Flutter**: Follow Flutter's official formatting guidelines
- **Comments**: Add comments for complex logic or non-obvious implementations
- **Naming**: Use descriptive, consistent naming conventions

### Reporting Issues
When reporting issues, please include:
- Steps to reproduce the problem
- Expected vs actual behavior
- Screenshots or logs if applicable
- Environment details (OS, device, browser version)

### Pull Request Process
1. Ensure your code follows the project's style guidelines
2. Update documentation if needed
3. Write clear commit messages
4. Reference any related issues in your PR description
5. Await code review from maintainers

## License
This project is open source and available for modification and distribution.

## Acknowledgments
- YouTube Music API (via ytmusicapi)
- YouTube download capabilities (via yt-dlp)
- Flutter framework for cross-platform UI
- FastAPI for high-performance Python backend
- All contributors who help improve this project