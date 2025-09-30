# Project Blueprint

## Overview

This document outlines the features and implementation details of the Sikkim Monasteries application. It serves as a living document that will be updated as the application evolves.

## Initial Version

### Style and Design

- **Theming**: The application uses a custom theme with a light and dark mode. The color scheme is based on a primary color of deep purple and a secondary color of marigold orange. The typography is based on the Google Fonts Oswald and Roboto.
- **UI Components**: The application uses modern UI components such as cards with rounded corners and drop shadows to create a visually appealing and intuitive user interface.

### Features

- **Monastery List**: The main screen of the application displays a list of monasteries in Sikkim. Each monastery is represented by a card with a banner image and the name of the monastery.
- **Monastery Detail**: Tapping on a monastery in the list navigates to a detail screen that displays more information about the monastery, including a description, an image gallery, and other relevant information.
- **Interactive Map**: An interactive map displays the locations of the monasteries. Each monastery is represented by a marker on the map.
- **Chatbot**: A chatbot allows users to ask questions about the monasteries.

## Current Session Changes

### Refactoring

- **`Monastery` Model**: The `Monastery` model was refactored to include a `description` field and to change the `location` field from a `String` to a `LatLng` object and the `establishmentYear` to an `int`.
- **`app_data.dart`**: The `app_data.dart` file was updated to match the new `Monastery` model.

### Bug Fixes

- **UI Files**: The UI files (`chatbot_screen.dart`, `monastery_detail_screen.dart`, `monastery_list_screen.dart`, `interactive_map_screen.dart`) were updated to use the new `Monastery` model. This fixed errors that were caused by the outdated field names.
- **Analysis Errors**: All analysis errors were fixed, including an unused import in `interactive_map_screen.dart`.

### Documentation

- **`README.md`**: A `README.md` file was created to provide an overview of the project.
- **`blueprint.md`**: This `blueprint.md` file was created to document the project's features and the changes made in this session.
