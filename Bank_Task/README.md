# Bank_Task
📖 Project Overview
This project is an iOS application developed using SwiftUI, following the MVVM (Model-View-ViewModel) design pattern and Clean Architecture principles.
The main objective is to build a scalable, maintainable, testable, and modular application by separating business logic, UI components, and data management into independent layers.
The architecture promotes separation of concerns, dependency injection, protocol-oriented programming, and reusable components.
🏗️ Architecture
The application follows MVVM + Clean Architecture, organized into three primary layers.
1. Presentation Layer
Responsible for displaying the user interface and handling user interactions.
Components:
	•	View: SwiftUI screens and reusable UI components.
	•	ViewModel: Manages UI state, user actions, and presentation logic.
	•	UI State: Represents loading, success, and error states.
Responsibilities:
•	Display application data.
•	Handle user interactions.
•	Communicate with domain use cases.
•	Update the UI when application state changes.
2. Domain Layer
Contains the core business logic of the application.
Components:
	•	Entities: Core business models.
	•	Use Cases: Individual business operations.
	•	Repository Protocols: Define contracts for data access.
Responsibilities:
•	Implement business rules.
•	Remain independent of UI frameworks.
•	Define repository abstractions.
•	Support unit testing.
3. Data Layer
Responsible for retrieving, storing, and managing application data.
Components:
	•	Repository Implementations: Implement domain repository protocols.
	•	Remote Data Sources: Handle API communication.	
	•	DTOs: Represent API request and response structures.
	•	Mappers: Convert DTOs into domain entities.
Responsibilities:
•	Perform network requests.
•	Handle API responses.
•	Transform external data into domain models.
