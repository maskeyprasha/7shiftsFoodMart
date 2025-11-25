# Food Mart App

A modern SwiftUI iOS application showcasing a clean MVVM architecture, async/await networking, dependency injection, category-based filtering, reusable UI components, and unit test coverage. 

---
## Setup

1. Clone the repo  
2. Open `FoodMart.xcodeproj` in Xcode  
3. Run on iOS Simulator 18.2+

### **Requirements**
- iOS 18.2
- Xcode 16.2+

---

## Architecture Overview

Food Mart uses a **clean MVVM architecture**:

### **MVVM Layers**
- **Model**  
  Lightweight data structures (`FoodItemModel`, `FoodCategoryModel`) representing API entities.

- **ViewModel**  
  - Exposes `@Published` states to keep the UI reactive.  
  - Uses async/await functions (`fetchFoodItems`, `fetchCategories`).  
  - Implements a **state** using `AppState` (`.idle`, `.loading`, `.loaded`, `.error`).

- **View**  
  Built fully in SwiftUI using:
  - Reusable components (NavBar, ErroView, FoodItemCard)
  - Category filter Bttom sheet
  - Smooth transitions & animations

### **Networking Layer**
- Abstracted into `NetworkManagerProtocol`
- Real and mock implementations  
- Uses **async/await** 
- `FoodServices` injected into the ViewModel which leads to easy test

### **Dependency Injection**
All networking dependencies are passed into ViewModels, enabling:
- Unit testing without network calls  
- No shared singletons  

---

## 📁 Project Structure

### **Helpers**
- **AppViews** – Reusable UI elements (buttons, alerts, layout helpers)
- **Networking** – Async/await networking, service protocols, error handling
- **AppConstants** – All constant files
- **AppSpacing** – Centralized spacing values for consistent layout
- **AppStrings** – All text constants in one place
- **AppState** – Enum describing UI state (loading, error, loaded)

### **Modules**
#### `FoodListView`
- **Model**
  - `FoodCategoryModel`
  - `FoodItemModel`
- **View**
  - `FoodListView`
  - `CategorySheet`
- **ViewModel**
  - `FoodItemListViewModel` (main logic + networking)

---

## Testing

The project includes unit tests covering:
- Loading success and failure
- Filtering logic
- State Test
- Mock services for predictable results

Key techniques:
- async test methods  
- Dependency injection for service mocks  
- Testable and isolated ViewModel logic  

---

## Screenshots

![Landing Page](FoodMart/Images/LandingPage.png)  
![Error Page](FoodMart/Images/ErrorPage.png)  
![Filtered Page](FoodMart/Images/FilteredPage.png)  
![Toggle Page](FoodMart/Images/TogglePage.png)

