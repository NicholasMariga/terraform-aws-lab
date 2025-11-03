const express = require('express');
const app = express();
const port = 5000;

app.get('/', (req, res) => {
  res.send('Welcome to the Node.js Docker App!');
});


app.get('/api', (req, res) => {
    res.send('Hello from Node.js API!');
});

app.listen(port, () => {
    console.log(`API running on port ${port}`);
});
