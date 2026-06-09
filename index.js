const express = require('express');
const cors    = require('cors');
const path    = require('path');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

// Servir archivos estáticos del frontend
app.use(express.static(path.join(__dirname, 'fronend')));

// Rutas API
app.use('/api/partidos',        require('./routes/partidos'));
app.use('/api/curules',         require('./routes/curules'));
app.use('/api/aprobacion',      require('./routes/aprobacion'));
app.use('/api/presidentes',     require('./routes/presidentes'));
app.use('/api/hitos',           require('./routes/hitos'));
app.use('/api/ramas',           require('./routes/ramas'));
app.use('/api/entes-control',   require('./routes/entesControl'));

// Health check
app.get('/api/health', (req, res) => res.json({ ok: true }));

// Ruta raíz → HTML
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'fronend', 'politica colombiana.html'));
});

// 404
app.use((req, res) => res.status(404).json({ error: 'Ruta no encontrada' }));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Servidor corriendo en http://localhost:${PORT}`));
