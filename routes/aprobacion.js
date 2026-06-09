const router = require('express').Router();
const db = require('../db');

// GET /api/aprobacion          → serie temporal
router.get('/', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM aprobacion ORDER BY fecha_ref');
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// GET /api/aprobacion/ultimo   → último registro
router.get('/ultimo', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM aprobacion ORDER BY fecha_ref DESC LIMIT 1');
    res.json(rows[0] || {});
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// GET /api/aprobacion/temas    → aprobación por tema
router.get('/temas', async (req, res) => {
  try {
    const { anio } = req.query;
    let sql = 'SELECT * FROM aprobacion_temas';
    const params = [];
    if (anio) { sql += ' WHERE anio=?'; params.push(anio); }
    sql += ' ORDER BY porcentaje DESC';
    const [rows] = await db.query(sql, params);
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// POST /api/aprobacion
router.post('/', async (req, res) => {
  try {
    const { periodo, fecha_ref, aprobacion, desaprobacion, fuente } = req.body;
    const [result] = await db.query(
      'INSERT INTO aprobacion (periodo,fecha_ref,aprobacion,desaprobacion,fuente) VALUES (?,?,?,?,?)',
      [periodo, fecha_ref, aprobacion, desaprobacion, fuente]
    );
    res.status(201).json({ id: result.insertId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

module.exports = router;
