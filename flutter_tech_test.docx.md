**Flutter Engineer**

Take-Home Technical Assignment

| Role: Senior Flutter Engineer Format: Individual take-home project Estimated time: 2 – 3 hours Submission: GitHub repository (public or private with access granted) |
| :------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

# **Overview**

This assignment asks you to build a small but complete Flutter application that demonstrates your ability to work with device location services, perform calculations, manage local state or persistence, and build a clean user interface.

We are not looking for a production-ready app — we are evaluating how you approach structure, code quality, and problem-solving. Focus on writing clear, maintainable code rather than adding extra polish.

# **Requirements**

## **1\. Start / Stop Tracking**

Implement a toggle button that starts and stops location tracking.

When tracking is started, the app must:

- Fetch mock target data from a backend endpoint. The endpoint should return a JSON payload in the following format:

| { "id": "001", "target_lat": 1.265, "target_lng": 103.695 } |
| :---------------------------------------------------------- |

- Begin collecting the device's current location at a 5-second interval (foreground only).

When tracking is stopped, all location collection must cease immediately.

## **2\. Distance Calculation**

For each location reading, compute the distance between the device and the target coordinates using the Haversine formula. The result should be expressed in metres or kilometres.

## **3\. Data Storage**

Each reading must be stored and must include the following fields:

| Field         | Description                                  |
| :------------ | :------------------------------------------- |
| **timestamp** | Date and time the reading was captured       |
| **latitude**  | Device latitude at time of reading           |
| **longitude** | Device longitude at time of reading          |
| **distance**  | Calculated distance from the target location |

You may use either in-memory storage or a local persistence solution such as Hive or SQLite — your choice.

## **4\. UI Display**

Display all captured readings in a scrollable list. Each list item must show:

- Timestamp

- Latitude and longitude

- Computed distance from the target

## **5\. Filtering**

Provide a control that lets the user filter the displayed list to show only the most recent N readings, where N can be:

- 5 readings

- 10 readings

- 15 readings

- 20 readings

# **Technical Notes**

Please keep the following in mind as you build your solution:

- Use any Flutter-compatible state management approach you are comfortable with (Provider, Bloc, Riverpod, etc.).

- The mock backend endpoint can be a local server, a static JSON file, or a hosted mock — whichever is most convenient. Please include clear setup instructions in your README.

- Location permissions handling should be implemented gracefully.

- There is no strict requirement on visual design; however, the UI should be clean and functional.

# **What We Are Evaluating**

We will review your submission against the following criteria:

| Area                  | What we look for                                        |
| :-------------------- | :------------------------------------------------------ |
| **Code quality**      | Readability, structure, separation of concerns          |
| **Flutter knowledge** | Correct use of widgets, lifecycle, and async patterns   |
| **Problem-solving**   | Accuracy of the Haversine implementation and data flow  |
| **Architecture**      | How the app is organised at a high level                |
| **README**            | Clear setup, run instructions, and any assumptions made |
