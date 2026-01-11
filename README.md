# MERYCAP - Fashion E-Commerce App

## Project Overview

MERYCAP is a fashion e-commerce mobile application developed with SwiftUI for iOS/iPadOS. The application allows users to browse, search, filter, and purchase fashion products including clothing, shoes, jewelry, and accessories.

## Table of Contents

1. [Project Structure](#project-structure)
2. [Architecture](#architecture)
3. [Features](#features)
4. [Use Cases](#use-cases)
5. [Technical Requirements](#technical-requirements)
6. [Installation](#installation)

---

## Project Structure

```
meryApp2.swiftpm/
|-- merycapApp.swift              # Application entry point
|-- Package.swift                 # Swift Package Manager configuration
|-- Assets.xcassets/              # Image assets for products
|-- Custom/                       # Reusable UI components
|   |-- BottomTabBar.swift        # Bottom navigation bar
|   |-- CustomNavigationBar.swift # Custom header navigation
|   |-- SearchBarView.swift       # Search input component
|-- Domain/                       # Business logic and data models
|   |-- CartItem.swift            # Shopping cart item model
|   |-- Product.swift             # Product model and categories
|   |-- ProductStore.swift        # Centralized data store (Singleton)
|-- Resources/                    # Media resources
|   |-- thanks_for_buying.mp3     # Audio file for purchase confirmation
|   |-- WelcomeVideo.mov          # Welcome screen video
|-- ViewModel/                    # ViewModels (MVVM pattern)
|   |-- CartViewModel.swift       # Cart business logic
|   |-- HomeViewModel.swift       # Home screen business logic
|   |-- LikesViewModel.swift      # Favorites business logic
|   |-- MainTabView.swift         # Main tab navigation controller
|   |-- ProductDetailViewModel.swift # Product detail business logic
|-- Views/                        # User interface views
|   |-- CartView.swift            # Shopping cart screen
|   |-- ContentView 1.swift       # Alternative content view
|   |-- HomeView.swift            # Main product catalog screen
|   |-- LikesView.swift           # Favorites/wishlist screen
|   |-- ProductCardView.swift     # Product card component
|   |-- ProductDetailView.swift   # Product detail screen
|   |-- ThankYouView.swift        # Purchase confirmation screen
```

---

## Architecture

The application follows the **MVVM (Model-View-ViewModel)** architectural pattern:

### Models (Domain Layer)
- **Product**: Represents a fashion product with properties such as name, price, image, description, sizes, category, and like status.
- **ProductCategory**: Enum defining product categories (T-Shirts, Pants, Jewelry, Shoes, Jackets, Bags).
- **CartItem**: Represents an item in the shopping cart with product reference, selected size, and quantity.
- **ProductStore**: Singleton class that acts as a centralized data store managing products, liked items, and cart items.

### ViewModels
- **HomeViewModel**: Manages product listing, search functionality, and category filtering.
- **CartViewModel**: Handles shopping cart operations and total price calculations.
- **LikesViewModel**: Manages the user's favorite/liked products.
- **ProductDetailViewModel**: Handles product detail display and add-to-cart functionality.

### Views
- **MainTabView**: Root view containing the tab navigation.
- **HomeView**: Displays the product catalog with search and filter capabilities.
- **ProductDetailView**: Shows detailed product information with size selection.
- **CartView**: Displays shopping cart contents and checkout functionality.
- **LikesView**: Shows user's favorite products.
- **ThankYouView**: Purchase confirmation screen with audio feedback.

---

## Features

### Product Catalog
- Grid display of products with images and prices
- Horizontal scrollable category filters
- Real-time search functionality
- Product cards with quick like action

### Product Details
- Full-screen product image display
- Size selection interface
- Add to cart functionality
- Like/unlike toggle

### Shopping Cart
- View all cart items with details
- Quantity display per item
- Total price calculation
- Checkout with confirmation

### Favorites
- Save products to favorites
- View all liked products
- Quick access from product cards

### Navigation
- Bottom tab bar with four sections: Cart, Search/Catalog, Home, Likes
- Custom navigation headers
- Back navigation on detail views

---

## Use Cases

### UC-01: Browse Product Catalog

**Actor**: User

**Preconditions**: Application is running and user is on the home screen.

**Main Flow**:
1. User opens the application.
2. System displays the product catalog in a grid layout.
3. User scrolls through available products.
4. User views product images, names, and prices.

**Postconditions**: User has viewed the product catalog.

---

### UC-02: Search Products

**Actor**: User

**Preconditions**: User is on the home screen with the product catalog visible.

**Main Flow**:
1. User taps on the search bar.
2. User enters search terms (product name or description keywords).
3. System filters products in real-time based on the search query.
4. System displays matching products.

**Alternative Flow**:
- If no products match the search, system displays an empty grid.

**Postconditions**: User sees filtered products matching their search criteria.

---

### UC-03: Filter Products by Category

**Actor**: User

**Preconditions**: User is on the home screen.

**Main Flow**:
1. User views the horizontal category filter bar.
2. User taps on a category chip (All, T-Shirts, Pants, Jewelry, Shoes, Jackets, or Bags).
3. System highlights the selected category.
4. System filters and displays only products from the selected category.

**Alternative Flow**:
- User can tap "All" to remove category filter and view all products.

**Postconditions**: Product catalog shows only items from the selected category.

---

### UC-04: View Product Details

**Actor**: User

**Preconditions**: User is browsing the product catalog.

**Main Flow**:
1. User taps on a product card.
2. System navigates to the product detail screen.
3. System displays full product image, name, price, and description.
4. System shows available sizes for selection.
5. User can view all product information.

**Postconditions**: User is on the product detail screen viewing complete product information.

---

### UC-05: Add Product to Cart

**Actor**: User

**Preconditions**: User is on the product detail screen.

**Main Flow**:
1. User views the available sizes.
2. User taps on a size option to select it.
3. System highlights the selected size.
4. User taps the "ADD TO CART" button.
5. System adds the product with selected size to the cart.
6. System displays a confirmation message.

**Alternative Flow**:
- If no size is selected, the "ADD TO CART" button remains disabled.
- If the same product with the same size already exists in cart, system increments the quantity.

**Postconditions**: Product is added to the shopping cart.

---

### UC-06: Like/Unlike a Product

**Actor**: User

**Preconditions**: User is viewing products (catalog or detail screen).

**Main Flow**:
1. User taps the heart icon on a product card or detail screen.
2. System toggles the like status.
3. If liked, system adds product to the favorites list.
4. If unliked, system removes product from the favorites list.
5. Heart icon updates to reflect the current state (filled for liked, outline for unliked).

**Postconditions**: Product like status is updated and reflected in the favorites section.

---

### UC-07: View Favorites

**Actor**: User

**Preconditions**: User has liked at least one product.

**Main Flow**:
1. User taps the heart tab in the bottom navigation.
2. System navigates to the Likes screen.
3. System displays all liked products in a grid layout.
4. User can tap on products to view details.

**Alternative Flow**:
- If no products are liked, system displays "No liked products yet" message.

**Postconditions**: User views their list of favorite products.

---

### UC-08: View Shopping Cart

**Actor**: User

**Preconditions**: User has the application open.

**Main Flow**:
1. User taps the bag icon in the bottom navigation.
2. System navigates to the Cart screen.
3. System displays all cart items with product image, name, size, price, and quantity.
4. System calculates and displays the total price.

**Alternative Flow**:
- If cart is empty, system displays "Your cart is empty" message.

**Postconditions**: User views the contents of their shopping cart.

---

### UC-09: Complete Purchase

**Actor**: User

**Preconditions**: User has items in the shopping cart.

**Main Flow**:
1. User is on the Cart screen with items.
2. User reviews cart contents and total price.
3. User taps the "CONFIRM AND PAY" button.
4. System navigates to the Thank You screen.
5. System plays a confirmation audio ("thanks_for_buying.mp3").
6. System displays "THANKS FOR BUYING" message.

**Alternative Flow**:
- If cart is empty, the "CONFIRM AND PAY" button is disabled.

**Postconditions**: Purchase is confirmed and user receives audio-visual feedback.

---

### UC-10: Navigate Between Sections

**Actor**: User

**Preconditions**: Application is running.

**Main Flow**:
1. User views the bottom tab bar with four icons (Cart, Search, Home, Likes).
2. User taps on any tab icon.
3. System navigates to the corresponding section.
4. Selected tab is highlighted.

**Available Sections**:
- Cart: Shopping cart view
- Search/Magnifying Glass: Product catalog with search
- Home: Welcome/Home screen
- Heart: Favorites/Likes view

**Postconditions**: User is viewing the selected section.

---

## Technical Requirements

### Platform
- iOS 15.0 or later
- iPadOS 15.0 or later

### Frameworks
- SwiftUI (User Interface)
- AVFoundation (Audio playback)
- Combine (Reactive programming for data binding)

### Dependencies
- No external dependencies (uses native Apple frameworks only)

---

## Installation

1. Open the project folder in Xcode or Swift Playgrounds.
2. Ensure you have Xcode 14 or later installed.
3. Build and run the project on a simulator or physical device.
4. The application will launch with the main tab view.

---

## Data Model

### Product Categories

| Category   | Display Name |
|------------|--------------|
| tshirts    | T-Shirts     |
| pants      | Pants        |
| jewelry    | Jewelry      |
| shoes      | Shoes        |
| jackets    | Jackets      |
| bags       | Bags         |

### Product Attributes

| Attribute   | Type             | Description                          |
|-------------|------------------|--------------------------------------|
| id          | UUID             | Unique identifier                    |
| name        | String           | Product name                         |
| price       | Double           | Price in dollars                     |
| imageName   | String           | Asset image name                     |
| description | String           | Product description                  |
| sizes       | [String]         | Available sizes                      |
| category    | ProductCategory  | Product category                     |
| isLiked     | Bool             | Whether product is in favorites      |

---

## Authors

- Created by stud on 18/11/2025

## Version

- Version 1.0
- Last updated: January 2026
