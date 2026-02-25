# Azeroth Market Watch - Backend Plan

Este documento detalla los pasos para la implementación del MVP del backend de Azeroth Market Watch utilizando Ruby on Rails.

## 1. Inicialización del Proyecto
- [x] Crear el proyecto Rails en modo API: `rails new azeroth-backend --api`.
- [x] Configurar el `Gemfile` incluyendo las gemas `redis` y `rack-cors`.
- [x] Ejecutar `bundle install`.

## 2. Configuración de Redis
- [x] Configurar un inicializador para Redis (`config/initializers/redis.rb`).
- [x] Asegurar que el servidor Redis esté accesible.

## 3. Modelo y Estructura de Datos
- [x] Generar el modelo `Item` con los campos: `name`, `rarity`.
- [x] Nota: Los datos de precio (`current_price` y `price_history`) se almacenarán y gestionarán principalmente en Redis para cumplir con el requerimiento de "base de datos principal" para precios.

## 4. Service Objects
- [x] Crear `app/services/price_scraper_service.rb`.
- [x] Implementar la lógica de generación aleatoria de precios y actualización en Redis.

## 5. Controladores y Endpoints
- [x] Implementar `ItemsController`.
- [x] Endpoint `GET /items/:id/history`: Recuperar historial de Redis y formatear para JSON.
- [x] Endpoint `GET /alerts`: Calcular promedios históricos y filtrar ítems con caída > 20%.

## 6. Configuración de CORS
- [x] Configurar `config/initializers/cors.rb` para permitir `localhost:4200`.

## 7. Verificación y Pruebas
- [x] Realizar peticiones de prueba a los endpoints.
- [x] Validar la persistencia en Redis.
