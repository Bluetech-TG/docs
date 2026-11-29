import { defineConfig } from "astro/config";

export default defineConfig({
  site: process.env.ASTRO_SITE || "https://bluetech-tg.github.io",
  base: process.env.ASTRO_BASE || "/docs",
  trailingSlash: "always",
});
