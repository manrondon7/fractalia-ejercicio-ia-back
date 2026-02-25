# Historial de Prompts - Azeroth Market Watch

## 2026-02-22 12:56
**User:**
"Actúa como un experto en Ruby on Rails. Necesito crear un API backend para una app de WoW llamada 'Azeroth Market Watch'.

Por ahora crea una carpeta llamada NOTAS_IA dentro genera un archivo backend_plan.md y deja la planificacion paso a paso para lograr el objetivo, tambien genera un archivo user_prompts.md donde quiero guardas un historico de todos mis prompts de forma integra

Requerimientos Técnicos:

Crear un proyecto Rails en modo API (rails new azeroth-backend --api).

Configura Redis como base de datos principal para almacenar los precios actuales e históricos de los ítems (usa la gem 'redis').

Genera un modelo/controlador de Items que tenga: id, name, current_price, rarity y un array de price_history (timestamps y valores).

Crea un Service Object en Ruby llamado PriceScraperService que simule la actualización de precios de forma aleatoria cada vez que se llame (para fines del examen).

Implementa un endpoint GET /items/:id/history que devuelva los datos formateados para una gráfica (JSON simple).

Implementa un endpoint GET /alerts que identifique ítems cuyo precio haya bajado más del 20% respecto a su promedio histórico.

Configura CORS para permitir peticiones desde localhost:4200 (Angular).

Estilo de código: Sigue las convenciones de Rails, usa controladores delgados y servicios para la lógica. El código debe ser robusto pero simple para un MVP de 4 horas."

## 2026-02-22 13:07
**User:**
"ejecuta el plan que se detalla en @[NOTAS_IA/backend_plan.md] y registra toods mis prompts de forma integra en @[NOTAS_IA/user_prompts.md] respetando los prompts anteriores que ya estan en el archivo"

## 2026-02-22 13:32
**User:**
"intenta ejecutar el proyecto @[azeroth-backend] con WSL"

## 2026-02-22 13:46
**User:**
"ejecuta este proyecto con wsl"

## 2026-02-22 13:51
**User:**
"analiza el proyecto @[azeroth-backend] y genera en @[NOTAS_IA] dos archivos, uno llamado how_to_run.md donde especifiques que debo instalar y ejecutar en windows para correr el proyecto con wsl y otro archivo llamada documentation.md donde expliques cada uno de los endpoints con sus metodos, entradas y salidas"

## 2026-02-22 15:10
**User:**
"vamos a hacer un feature extra para el mvp, registra el propmt en @[azeroth-frontend/NOTAS_IA/user_prompts.md]  del front y en el @[azeroth-backend/NOTAS_IA/user_prompts.md] del back vamos a trabajar en:


## 2026-02-22 15:15
**User:**
"en base al ultimo propmpt con la mejora extra crea un nuevo archivo llamada explicacion_feature_adicional.md en @[azeroth-frontend/NOTAS_IA] y en @[azeroth-backend/NOTAS_IA] y registra este ultimo prompt en @[azeroth-backend/NOTAS_IA/user_prompts.md]  y @[azeroth-frontend/NOTAS_IA/user_prompts.md] "
