const express = require('express');

const app = express();
const PORT = process.env.PORT || 3000;

app.get('/', (req, res) => res.json({ mensaje: 'Hola desde api-demo' }));
app.get('/health', (req, res) => res.json({ status: 'ok' }));

app.listen(PORT, () => console.log(`escuchando en el puerto ${PORT}`));
app.get('/puerto', (req, res) => res.json({ clave: 'valor' }));