const router = require('express').Router();
const db = require('../db');

router.get('/', async (req, res) => {
  try {
    const { posicion } = req.query;
    let sql = 'SELECT * FROM presidentes';
    const params = [];
    if (posicion) { sql += ' WHERE posicion=?'; params.push(posicion); }
    sql += ' ORDER BY anio_inicio DESC';
    const [rows] = await db.query(sql, params);
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

router.get('/:id', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM presidentes WHERE id=?', [req.params.id]);
    if (!rows.length) return res.status(404).json({ error: 'No encontrado' });
    res.json(rows[0]);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

module.exports = router;
