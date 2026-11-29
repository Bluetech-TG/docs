import { defineConfig } from "astro/config";

const allowedHostsEnv = process.env.ASTRO_ALLOWED_HOSTS;
const allowedHosts =
  !allowedHostsEnv || allowedHostsEnv === "true"
    ? true
    : allowedHostsEnv
        .split(",")
        .map((h) => h.trim())
        .filter(Boolean);

export default defineConfig({
  site: process.env.ASTRO_SITE || "https://bluetech-tg.github.io",
  base: process.env.ASTRO_BASE || "/docs",
  trailingSlash: "always",
  vite: {
    server: {
      allowedHosts,
    },
  },
});
