const express = require("express");
const os = require("os");

const app = express();
const PORT = process.env.PORT || 3000;

app.get("/", (_req, res) => {
  res.type("html").send(`<!DOCTYPE html>
<html lang="en">
<head><meta charset="utf-8"><title>Docker learn</title></head>
<body>
  <h1>Hello from Docker</h1>
  <p>Container hostname: <code>${os.hostname()}</code></p>
  <ul>
    <li><a href="/health">/health</a> — liveness</li>
  </ul>
</body>
</html>`);
});

app.get("/health", (_req, res) => {
  res.json({ status: "ok" });
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Listening on ${PORT}`);
});
