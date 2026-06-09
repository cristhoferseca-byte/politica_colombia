const router = require('express').Router();
const db = require('../db');

// GET /api/partidos  (query: ?activo=1)
router.get('/', async (req, res) => {
  try {
    const { activo } = req.query;
    let sql = 'SELECT * FROM partidos';
    const params = [];
    if (activo !== undefined) { sql += ' WHERE activo = ?'; params.push(activo); }
    const [rows] = await db.query(sql, params);
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// GET /api/partidos/:id
router.get('/:id', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM partidos WHERE id = ?', [req.params.id]);
    if (!rows.length) return res.status(404).json({ error: 'No encontrado' });
    res.json(rows[0]);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// POST /api/partidos
router.post('/', async (req, res) => {
  try {
    const { sigla, nombre, posicion, ideologia, lider, fundacion, descripcion, color_hex, color_bg, color_text } = req.body;
    const [result] = await db.query(
      'INSERT INTO partidos (sigla,nombre,posicion,ideologia,lider,fundacion,descripcion,color_hex,color_bg,color_text) VALUES (?,?,?,?,?,?,?,?,?,?)',
      [sigla, nombre, posicion, ideologia, lider, fundacion, descripcion, color_hex, color_bg, color_text]
    );
    res.status(201).json({ id: result.insertId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// PUT /api/partidos/:id
router.put('/:id', async (req, res) => {
  try {
    const campos = ['sigla','nombre','posicion','ideologia','lider','fundacion','descripcion','color_hex','color_bg','color_text','activo'];
    const sets = [], vals = [];
    for (const c of campos) {
      if (req.body[c] !== undefined) { sets.push(`${c}=?`); vals.push(req.body[c]); }
    }
    if (!sets.length) return res.status(400).json({ error: 'Sin campos para actualizar' });
    vals.push(req.params.id);
    await db.query(`UPDATE partidos SET ${sets.join(',')} WHERE id=?`, vals);
    res.json({ ok: true });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// DELETE /api/partidos/:id
router.delete('/:id', async (req, res) => {
  try {
    await db.query('DELETE FROM partidos WHERE id=?', [req.params.id]);
    res.json({ ok: true });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

module.exports = router;
