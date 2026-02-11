# WMS Inventory Component

Este repositorio contiene un módulo profesional de gestión de inventario desarrollado con Flutter, diseñado para sistemas de escritorio (Linux) con un enfoque en alta disponibilidad y rendimiento industrial.

This repository contains a professional inventory management module developed with Flutter, designed for desktop systems (Linux) with a focus on high availability and industrial performance.

## 🛠 Tech Stack & Architecture

*   **Framework:** Flutter (Desktop).
*   **State Management:** Riverpod (Reactive approach).
*   **Architecture:** Clean Architecture (Separation of concerns: Domain, Data, Presentation).
*   **Design Pattern:** Repository Pattern.

## 🚀 Features | Características

### Español
*   **Gestión CRUD Completa:** Interfaz optimizada para crear, leer, actualizar y eliminar productos.
*   **Buscador Optimizado:** Implementación de *Debouncing* para reducir la carga de CPU durante búsquedas en tiempo real.
*   **UI de Alta Densidad:** Diseño de tablas profesional para visualización de grandes volúmenes de datos.
*   **Gestión de Memoria:** Implementación estricta de protocolos de limpieza (`dispose`) para prevenir fugas de memoria en entornos 24/7.
*   **Interfaz Reactiva:** Sincronización inmediata entre la lógica de negocio y la interfaz de usuario.

### English
*   **Full CRUD Management:** Optimized interface for creating, reading, updating, and deleting products.
*   **Optimized Search:** *Debouncing* implementation to reduce CPU load during real-time searches.
*   **High-Density UI:** Professional table design for visualizing large data volumes.
*   **Memory Management:** Strict implementation of cleanup protocols (`dispose`) to prevent memory leaks in 24/7 environments.
*   **Reactive Interface:** Immediate synchronization between business logic and the user interface.

## 📂 Project Structure

*   `lib/domain`: Entities and Repository interfaces (The Core).
*   `lib/data`: Data sources and Repository implementations.
*   `lib/presentation`: UI Widgets, Screens, and Riverpod Providers.

