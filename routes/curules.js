const router = require('express').Router();
const db = require('../db');

// GET /api/curules  (query: ?camara=senado|camara  &partido_id=  &periodo=)
router.get('/', async (req, res) => {
  try {
    const { camara, partido_id, periodo } = req.query;
    let sql = `SELECT c.*, p.sigla, p.nombre, p.color_hex
               FROM curules c JOIN partidos p ON c.partido_id = p.id WHERE 1=1`;
    const params = [];
    if (camara)     { sql += ' AND c.camara=?';      params.push(camara); }
    if (partido_id) { sql += ' AND c.partido_id=?';  params.push(partido_id); }
    if (periodo)    { sql += ' AND c.periodo=?';     params.push(periodo); }
    const [rows] = await db.query(sql, params);
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// GET /api/curules/resumen  → totales por cámara
router.get('/resumen', async (req, res) => {
  try {
    const [rows] = await db.query(
      `SELECT p.sigla, p.nombre, p.color_hex,
              SUM(CASE WHEN c.camara='senado' THEN c.cantidad ELSE 0 END) AS senado,
              SUM(CASE WHEN c.camara='camara' THEN c.cantidad ELSE 0 END) AS camara
       FROM curules c JOIN partidos p ON c.partido_id=p.id
       GROUP BY p.id ORDER BY senado DESC`
    );
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

module.exports = router;
