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
🔄 Data Flow
The application follows a unidirectional data flow:
	1	View: The user performs an action.
	2	ViewModel: Receives the action and invokes a use case.
	3	Use Case: Executes business logic.
	4	Repository Protocol: Defines the required data operation.
	5	Repository Implementation: Retrieves data from remote or local sources.
	6	ViewModel: Processes the result and updates UI state.
	7	View: Automatically reflects the updated state.
The Domain layer defines repository contracts, while the Data layer implements them. This keeps business logic independent of networking and storage technologies.
✨ Key Features
•	Clean and scalable project structure.
•	Separation of UI, business logic, and data access.
•	Reusable SwiftUI components.
•	Protocol-based repository pattern.
•	Dependency injection.
•	Asynchronous API integration.
•	Centralized error handling.
•	Reactive UI state management.
•	Unit-testable business logic.
🎯 Benefits of MVVM Clean Architecture
1. Separation of Concerns
Each layer has a specific responsibility, making the application easier to understand and maintain.
2. Testability
Business logic and ViewModels can be tested independently using mock repositories and dependencies.
3. Scalability
New features can be added without significantly affecting existing functionality.
4. Maintainability
Changes to networking, storage, or UI implementation can be isolated within their respective layers.
5. Reusability
Shared components, business rules, and services can be reused across multiple features.
6. Dependency Inversion
High-level business logic depends on abstractions rather than concrete implementations.

