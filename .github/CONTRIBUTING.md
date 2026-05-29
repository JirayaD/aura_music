# Contributing to Aura Music

Thank you for considering contributing to Aura Music! We welcome contributions from the community to make this project better.

## How to Contribute

There are several ways you can contribute to Aura Music:

1. **Report bugs** - If you find a bug, please report it with detailed steps to reproduce
2. **Suggest features** - Have an idea for a new feature? Let us know!
3. **Improve documentation** - Help us make our documentation clearer and more comprehensive
4. **Fix bugs** - Found a bug and know how to fix it? Submit a pull request!
5. **Add features** - Implement new features following our guidelines

## Getting Started

1. Fork the repository on GitHub
2. Clone your fork locally:
   ```bash
   git clone https://github.com/YOUR_USERNAME/aura_music.git
   ```
3. Create a new branch for your changes:
   ```bash
   git checkout -b feature-or-fix-name
   ```
4. Make your changes
5. Test your changes thoroughly
6. Commit your changes with a clear commit message
7. Push to your fork and submit a pull request

## Development Setup

### Backend
1. Navigate to the backend directory:
   ```bash
   cd aura_music/backend
   ```
2. Install dependencies:
   ```bash
   pip install fastapi uvicorn ytmusicapi yt-dlp
   ```
3. Run the server:
   ```bash
   python main.py
   ```

### Frontend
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

## Code Style Guidelines

### Python (Backend)
- Follow [PEP 8](https://pep8.org/) guidelines
- Use descriptive variable and function names
- Add docstrings for public functions and classes
- Keep functions focused on a single responsibility
- Handle exceptions appropriately

### Dart/Flutter (Frontend)
- Follow Flutter's [official formatting guidelines](https://dart.dev/guides/language/effective-dart/style)
- Use descriptive variable and function names
- Comment complex logic
- Separate UI logic from business logic where possible
- Use const constructors when applicable for performance

### General
- Write clear, concise commit messages
- Keep pull requests focused on a single change or feature
- Update documentation when adding or changing functionality
- Add tests for new functionality when applicable

## Pull Request Process

1. Ensure your code follows the project's style guidelines
2. Make sure your changes don't break existing functionality
3. Update the README.md if needed for new features or changes
4. Write a clear pull request title and description
5. Reference any related issues in your pull request description
6. Await review from project maintainers
7. Address any feedback from reviewers promptly

## Reporting Bugs

When reporting bugs, please include:
- A clear and descriptive title
- Steps to reproduce the issue
- Expected behavior vs. actual behavior
- Screenshots or screen recordings if applicable
- Environment details:
  - Operating system and version
  - Device type (if mobile)
  - Browser version (if web)
  - Backend and frontend versions

## Feature Requests

When suggesting features, please consider:
- How the feature aligns with the project's goals
- Whether the feature can be implemented as an extension
- Any potential privacy or security implications
- Whether similar functionality already exists

## Community Guidelines

- Be respectful and courteous to other contributors
- Welcome diverse perspectives and experiences
- Focus on finding the best solution for the project
- Give and accept constructive feedback gracefully
- Remember that we're all volunteers contributing our time

## License

By contributing to Aura Music, you agree that your contributions will be licensed under the same license as the project.

Thank you for contributing to Aura Music!