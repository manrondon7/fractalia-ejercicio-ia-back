# Documentación de Endpoints - Azeroth Market Watch API

El backend de Azeroth Market Watch es una API RESTful que gestiona precios de ítems de World of Warcraft en tiempo real utilizando **Redis** como base de datos de alta velocidad.

## Base URL
`http://localhost:3000`

---

## 1. Items

### `GET /items`
Obtiene el listado completo de ítems con sus precios actuales. Si la base de datos está vacía, se inicializa automáticamente con ítems semilla.

*   **Salida (JSON):**
    ```json
    {
      "items": [
        {
          "id": "uuid",
          "name": "Thunderfury, Blessed Blade...",
          "rarity": "legendary",
          "current_price": 250000.0,
          "average_price": 245000.0,
          "price_drop_percentage": 2.5
        }
      ]
    }
    ```

### `GET /items/:id`
Obtiene los detalles de un ítem específico.

*   **Entrada:** `id` (UUID del ítem)
*   **Salida:** Objeto ítem único o `404 Not Found`.

### `GET /items/:id/history`
Devuelve el historial cronológico de precios de un ítem, ideal para alimentar gráficas.

*   **Entrada:** `id` (UUID del ítem)
*   **Salida (JSON):**
    ```json
    {
      "item_id": "uuid",
      "item_name": "Nombre",
      "labels": ["2026-02-22T13:00:00Z", ...],
      "prices": [250.5, 260.0, ...]
    }
    ```

---

## 2. Alertas

### `GET /alerts`
Identifica y lista todos los ítems cuyo precio actual ha caído más de un **20%** respecto a su promedio histórico almacenado en Redis.

*   **Salida (JSON):**
    ```json
    {
      "alert_count": 2,
      "threshold": "20%",
      "alerts": [
        {
          "id": "uuid",
          "name": "Black Lotus",
          "drop_percentage": 24.5
        }
      ]
    }
    ```

---

## 3. Simulación de Mercado (Scraping)

### `POST /items/scrape`
Simula una actualización masiva de precios para **todos** los ítems. Cada ítem fluctuará aleatoriamente basándose en su rareza (los Legendarios son más volátiles).

*   **Salida (JSON):** Resumen de actualizaciones incluyendo precio anterior, nuevo precio y porcentaje de cambio.

### `POST /items/:id/scrape`
Simula la actualización de precio para un **único** ítem específico.

*   **Entrada:** `id` (UUID)
*   **Salida:** Detalle de la actualización del ítem.

---

## 4. Otros

### `GET /up`
Endpoint de salud. Devuelve `200 OK` si el servidor está vivo.

### Configuración de CORS
Permite peticiones desde:
*   `http://localhost:4200` (Angular Dev Server)
*   `http://127.0.0.1:4200`
