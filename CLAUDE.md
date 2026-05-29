# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview
Aura Music is a music streaming application consisting of:
- **Backend**: Python/FastAPI service running on port 8000 that interfaces with YouTube Music API
- **Frontend**: Flutter mobile app that consumes the backend API to display and play music

## Development Commands

### Backend (Python/FastAPI)
- Start development server: `cd aura_music/backend && python main.py`
- The backend runs on http://127.0.0.1:8000
- API endpoints:
  - GET `/trending` - Get trending music
  - GET `/search?q=query` - Search for music
  - GET `/stream/{video_id}` - Stream audio for a YouTube video

### Frontend (Flutter)
- Get Flutter dependencies: `cd aura_music/frontend && flutter pub get`
- Run the app: `cd aura_music/frontend && flutter run`
- Supported platforms: iOS, Android, Web, macOS, Linux, Windows
- Hot reload: Press 'r' in the terminal where flutter run is executing
- Hot restart: Press 'R' in the terminal where flutter run is executing

### Testing
- Backend tests: No test framework visible; manual testing via API endpoints
- Frontend tests: Located in `aura_music/frontend/test/` directory
- Run frontend tests: `cd aura_music/frontend && flutter test`

## Architecture Overview

### Backend Architecture
- **Framework**: FastAPI with Uvicorn server
- **Key Files**:
  - `main.py`: Main application file containing all API routes
- **External Services**:
  - YouTube Music API (via `ytmusicapi` package)
  - YouTube download (via `yt-dlp` package)
- **Middleware**: CORS configured to allow all origins
- **Audio Streaming**: Uses temporary file download approach to bypass browser restrictions

### Frontend Architecture
- **Framework**: Flutter with Material Design
- **State Management**: StatefulWidget with setState() for simple state updates
- **Key Files**:
  - `lib/main.dart`: Entry point containing app structure and UI
  - `AuraMusicApp`: Root widget configuring theme and routes
  - `DiscoverScreen`: Main screen showing trending music with pull-to-refresh pattern
- **UI Components**:
  - Custom AppBar with gradient background
  - SliverList for efficient scrolling of music tracks
  - Frosted glass mini-player at bottom for playback controls
- **Networking**: Uses Dart's `http` package to communicate with backend API
- **JSON Parsing**: Converts backend responses to Dart objects for UI display

## Important Notes
1. The backend must be running on port 8000 for the Flutter app to function correctly
2. The Flutter app expects the backend at `http://127.0.0.1:8000`
3. Audio streaming works by downloading files temporarily and serving them directly
4. The app uses a dark theme with purple/black color scheme
5. No authentication is currently implemented - all API endpoints are public

## Common Development Tasks
- To modify backend API: Edit `aura_music/backend/main.py`
- To modify frontend UI: Edit `aura_music/frontend/lib/main.dart`
- To add new frontend screens: Create new widgets in the lib directory
- To update Flutter dependencies: Modify `pubspec.yaml` and run `flutter pub get`
- To update Python dependencies: Use pip with requirements.txt (if present) or modify imports directly

## Debugging
- Backend logs: Visible in terminal where `python main.py` is running
- Flutter logs: Visible in terminal where `flutter run` is executing
- Network issues: Check that backend is accessible from frontend device/emulator
- Audio issues: Verify yt-dlp can download the requested video format