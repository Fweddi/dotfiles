"use strict";
// Shared scaffolding for the small listeners that run on the Mac and are called
// from the devcontainer (voice-listener, clipboard-listener). Each listener only
// supplies its routes; the HTTP server, body reading and logging live here.
const http = require("http");

const log = (...args) => console.log(new Date().toISOString().slice(11, 19), ...args);

function readBody(req, limit = 100000) {
  return new Promise((resolve, reject) => {
    const chunks = [];
    let size = 0;
    req.on("data", (c) => {
      size += c.length;
      if (size > limit) {
        reject(new Error("body too large"));
        req.destroy();
      } else chunks.push(c);
    });
    req.on("end", () => resolve(Buffer.concat(chunks).toString("utf8")));
    req.on("error", reject);
  });
}

// `routes` maps "METHOD /path" to an async handler that receives the request and
// returns [statusCode, jsonBody]. Anything it throws becomes a 400.
function createListener(routes) {
  return http.createServer(async (req, res) => {
    const send = (code, obj) => {
      res.writeHead(code, { "Content-Type": "application/json" });
      res.end(JSON.stringify(obj));
    };
    try {
      const handler = routes[`${req.method} ${req.url}`];
      if (!handler) return send(404, { error: "not found" });
      send(...(await handler(req)));
    } catch (err) {
      send(400, { error: err.message });
    }
  });
}

module.exports = { createListener, readBody, log };
