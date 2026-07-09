# 🎬 Nova Flix

**Nova Flix** is a **personal streaming app** built with **Flutter**, bringing you **Movies, Series, and Live TV** all in one place!  
Stream your favorite content **smoothly and fast**, powered by the **Xtream Codes API** and designed with **Clean Architecture** for **high performance and scalability**.

---

## 📌 Table of Contents 
- [Screenshots](#-screenshots)
- [Features](#-features) 
- [Tech Stack](#-tech-stack)
- [Architecture](#-architecture)
- [State Management](#-state-management)
- [Local Storage (Hive)](#-local-storage-hive)
- [API Integration](#-api-integration)
- [Dependency Injection](#-dependency-injection)
- [Performance](#-performance)



--- 
<table>
<tr>
  <td><img src="assets/images/Group5.png" alt="Home Screen" width="200"/></td>
  <td><img src="assets/images/Group2.png" alt="Movie Details" width="200"/></td>
  <td><img src="assets/images/Group1.png" alt="Series Screen" width="200"/></td>
  <td><img src="assets/images/Group4.png" alt="Live TV" width="200"/></td>
</tr>
</table>

--- 

## 🚀 Features
- 🎞 **Movies** – Browse and watch movies  
- 📚 **Series** – Explore full seasons and episodes  
- 🔴 **Live TV** – Stream IPTV channels  
- 🔍 **Search** – Find movies, series, and channels  
- ▶️ **Video Playback** – Smooth video player integration  
- ⚡ **Pagination** – Fast data loading  
- 📦 **Local Cache (Hive)** – Save and load data quickly  
- 🔐 **Secure API Handling**  
- 🚀 **Optimized performance with Isolates**
 

--- 
## 🛠 Tech Stack
- **Flutter**
- **Dart**
- **Clean Architecture**
- **Cubit (Bloc)**
- **Xtream Codes API**
- **Dio**
- **Hive**
- **get_it**
- **Isolates**
- **Pagination**
- **Video Player**

---
## 🏛 Architecture
This project follows **Clean Architecture**, providing scalability, testability, and separation of concerns. 

---

## 🧠 State Management
Nova Flix uses **Cubit (Bloc)** for:
- UI State Control  
- Loading & Error Handling  
- Pagination Management  
- Search State  
- Movies/Series/Live TV states 

---
## 🗄 Local Storage (Hive)
Hive is used to:
- Cache categories  
- Save browsing history  
- Improve app performance  
- Reduce API calls  
Benefits:
- Very fast  
- No blocking UI  
- Good for large local datasets  

---

## 🔌 API Integration
Nova Flix integrates with **Xtream Codes API** to fetch:
- VOD (Movies)  
- Series  
- Live TV Channels  

Using:
- **Dio** for network requests  
- Interceptors for logging/errors  
- Retry mechanism  
- Clean API service layer  

---

## 🧩 Dependency Injection
Using **get_it** for:
- Repositories  
- UseCases  
- API Services  
- Cubits  
- Local storage  

This ensures modular and testable architecture.

---

## ⚡ Performance Boosters
To deliver a smooth user experience:
- **Isolates** for heavy operations  
- **Dio caching & optimization**  
- **Hive caching**  
- **Pagination** for movies & series  
- **Low memory usage**

---



## 📸 Screenshots
Add your screenshots inside: