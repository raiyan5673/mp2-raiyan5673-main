# MP Report

## Personal Information

<<<<<<< HEAD
- Name: Your Name
- AID: A12345678
=======
- Name: Raiyan Siddiqui
- AID: A20516097
>>>>>>> 661a2ca (Initial commit for MP2 Flutter profile page)

## Self-Evaluation Checklist

Tick the boxes (i.e., fill them with 'X's) that apply to your submission:

<<<<<<< HEAD
- [ ] The app builds without error
- [ ] I tested the app in at least one of the following platforms (check all
      that apply):
  - [ ] iOS simulator / MacOS
  - [ ] Android emulator
  - [ ] Google Chrome
  - [ ] Windows Edge
- [ ] The page displays correctly in a window of at least 1024x768 pixels
- [ ] The layout contains at least 4 distinct sections
- [ ] The layout makes use of the required widgets
- [ ] The page uses at least three images
- [ ] The page utilizes at least one nested row/column widget
- [ ] The implementation uses a data model class to represent user information

## Summary and Reflection

Replace this paragraph with a brief summary of notable implementation decisions
you made and any additional notes that might help us evaluate your submission,
including what you weren't able to get working correctly.

Replace this paragraph with notes on what you enjoyed/disliked, found
challenging, or wish you had known before starting this MP.
=======
- [X] The app builds without error
- [X] I tested the app in at least one of the following platforms (check all
      that apply):
  - [ ] iOS simulator / MacOS
  - [ ] Android emulator
  - [X] Google Chrome
  - [ ] Windows Edge
- [X] The page displays correctly in a window of at least 1024x768 pixels
- [X] The layout contains at least 4 distinct sections
- [X] The layout makes use of the required widgets
- [X] The page uses at least three images
- [X] The page utilizes at least one nested row/column widget
- [X] The implementation uses a data model class to represent user information

## Summary and Reflection

For this machine problem, I focused on creating a clean, organized layout that showcases multiple Flutter layout widgets while maintaining separation between data and UI. I structured the app using custom data model classes (`UserInfo`, `EducationEntry`, and `ProjectInfo`) to store profile information separately from widget definitions. This made the code reusable and scalable for future expansion. The profile screen uses a `ListView` to allow smooth scrolling and prevent overflow errors, while each content section is encapsulated in a reusable `_Section` widget with consistent styling. I also incorporated nested `Row` and `Column` widgets within the About and Contact sections to satisfy layout depth requirements. Visual distinctiveness was achieved using rounded containers, padding, and consistent theming from `ColorScheme.fromSeed`.

The app includes five sections—About, Contact, Education, Projects, and Photos—with at least three images and multiple chips for interests and technologies. I ensured that each section remains legible at 1024×768 resolution and avoids layout overflow issues. The design intentionally mimics a modern, card-based interface similar to social or professional networking apps.

I enjoyed experimenting with Flutter’s layout system, especially how easily it allows composition through nested widgets. Building this assignment helped me understand widget trees, alignment behavior, and theming more deeply. I found it particularly rewarding to see how separating data from UI improved code clarity and maintainability. However, I initially struggled with widget nesting and spacing—especially ensuring that rows and columns didn’t overflow on smaller screens. Debugging those alignment issues taught me to rely more on `Expanded`, `SizedBox`, and padding for responsive design.

If I were to start over, I would plan the widget hierarchy on paper first to avoid refactoring later. I also wish I had explored `GridView` and more complex layout widgets earlier to make the photo section more dynamic. Overall, this MP was a fun way to connect visual design principles with solid code structure, and I now feel more confident building structured UIs in Flutter.
>>>>>>> 661a2ca (Initial commit for MP2 Flutter profile page)
