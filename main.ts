const PORT = parseInt(Deno.env.get("PORT") || "8000");

async function handler(req: Request): Promise<Response> {
  const url = new URL(req.url);
  
  // Serve static files
  if (url.pathname === "/" || url.pathname === "/index.html") {
    try {
      const html = await Deno.readTextFile("./static/index.html");
      return new Response(html, {
        headers: { "content-type": "text/html; charset=utf-8" },
      });
    } catch {
      return new Response("File not found", { status: 404 });
    }
  }
  
  // API endpoint
  if (url.pathname === "/api/hello") {
    const data = {
      message: "Hello from Deno on Sandstorm!",
      timestamp: new Date().toISOString(),
      deno: Deno.version.deno,
    };
    return new Response(JSON.stringify(data, null, 2), {
      headers: { "content-type": "application/json" },
    });
  }
  
  return new Response("Not found", { status: 404 });
}

console.log(`Deno server running on port ${PORT}`);

Deno.serve({
  port: PORT,
  hostname: "127.0.0.1",
  handler,
});