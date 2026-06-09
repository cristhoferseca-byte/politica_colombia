# Política Colombiana — Backend API

## Instalación

```bash
npm install
cp .env.example .env   # edita con tus credenciales MySQL
node index.js
```

## Variables de entorno (`.env`)

| Variable | Default        |
|----------|---------------|
| PORT     | 3000          |
| DB_HOST  | localhost     |
| DB_USER  | root          |
| DB_PASS  | (vacío)       |
| DB_NAME  | politica_col  |

> Importa primero `database.sql` en MySQL antes de iniciar el servidor.

---

## Endpoints

### Partidos  `/api/partidos`

| Método | Ruta               | Descripción                  | Query params |
|--------|--------------------|------------------------------|--------------|
| GET    | `/`                | Lista todos los partidos     | `?activo=1`  |
| GET    | `/:id`             | Un partido por ID            | —            |
| POST   | `/`                | Crear partido                | Body JSON    |
| PUT    | `/:id`             | Actualizar campos            | Body JSON    |
| DELETE | `/:id`             | Eliminar partido             | —            |

**Body POST/PUT:**
```json
{
  "sigla": "PH", "nombre": "Pacto Histórico", "posicion": "Izquierda",
  "ideologia": "...", "lider": "Gustavo Petro", "fundacion": 2021,
  "descripcion": "...", "color_hex": "#d4874a",
  "color_bg": "#3a2010", "color_text": "#d4874a"
}
```

---

### Curules  `/api/curules`

| Método | Ruta        | Descripción                        | Query params                              |
|--------|-------------|------------------------------------|-------------------------------------------|
| GET    | `/`         | Lista curules con nombre de partido| `?camara=senado\|camara&partido_id=&periodo=` |
| GET    | `/resumen`  | Totales senado + cámara por partido| —                                         |

---

### Aprobación  `/api/aprobacion`

| Método | Ruta       | Descripción              | Query params |
|--------|------------|--------------------------|--------------|
| GET    | `/`        | Serie temporal completa  | —            |
| GET    | `/ultimo`  | Último dato registrado   | —            |
| GET    | `/temas`   | Aprobación por tema      | `?anio=2025` |
| POST   | `/`        | Agregar nuevo dato       | Body JSON    |

**Body POST:**
```json
{
  "periodo": "Jun 2025", "fecha_ref": "2025-06-01",
  "aprobacion": 39.5, "desaprobacion": 54.0, "fuente": "Invamer"
}
```

---

### Presidentes  `/api/presidentes`

| Método | Ruta    | Descripción               | Query params      |
|--------|---------|---------------------------|-------------------|
| GET    | `/`     | Lista (más reciente primero)| `?posicion=Derecha` |
| GET    | `/:id`  | Un presidente por ID      | —                 |

---

### Hitos  `/api/hitos`

| Método | Ruta    | Descripción              | Query params         |
|--------|---------|--------------------------|----------------------|
| GET    | `/`     | Lista cronológica        | `?categoria=paz`     |
| GET    | `/:id`  | Un hito por ID           | —                    |

Categorías disponibles: `constitucional`, `conflicto`, `politico`, `paz`, `elecciones`, `general`

---

### Ramas del Estado  `/api/ramas`

| Método | Ruta | Descripción    |
|--------|------|----------------|
| GET    | `/`  | Lista las 3 ramas |

---

### Entes de Control  `/api/entes-control`

| Método | Ruta | Descripción              |
|--------|------|--------------------------|
| GET    | `/`  | Lista los 4 entes        |

---

### Health Check

```
GET /api/health  →  { "ok": true }
```
