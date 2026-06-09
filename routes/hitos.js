const router = require('express').Router();
const db = require('../db');

// GET /api/hitos  (query: ?categoria=)
router.get('/', async (req, res) => {
  try {
    const { categoria } = req.query;
    let sql = 'SELECT * FROM hitos';
    const params = [];
    if (categoria) { sql += ' WHERE categoria=?'; params.push(categoria); }
    sql += ' ORDER BY anio ASC, orden ASC';
    const [rows] = await db.query(sql, params);
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

router.get('/:id', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM hitos WHERE id=?', [req.params.id]);
    if (!rows.length) return res.status(404).json({ error: 'No encontrado' });
    res.json(rows[0]);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

module.exports = router;
