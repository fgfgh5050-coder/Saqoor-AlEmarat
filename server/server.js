const http = require("http");

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  res.setHeader("Content-Type", "application/json; charset=utf-8");

  if (req.url === "/health") {
    res.writeHead(200);
    res.end(JSON.stringify({
      status: "online",
      game: "Saqoor AlEmarat"
    }));
    return;
  }

  res.writeHead(200);
  res.end(JSON.stringify({
    message: "مرحباً بك في خادم صقور الإمارات"
  }));
});

server.listen(PORT, "0.0.0.0", () => {
  console.log(`Server running on port ${PORT}`);
});
