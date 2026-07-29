// @ts-check
import { defineConfig } from "astro/config";
import node from "@astrojs/node";
import path from 'path';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));

const devUrl = process.env.DEV_URL;

function devUrlBanner() {
  return {
    name: "dev-url-banner",
    hooks: {
      "astro:server:start": () => {
        if (process.env.DEV_URL) {
          console.log(`\n  \x1b[32m🌐 Public\x1b[0m  ${process.env.DEV_URL}/\n`);
        }
      },
    },
  };
}

// https://astro.build/config
export default defineConfig({
  output: "server",
  ...(devUrl && { site: devUrl }),
  adapter: node({
    mode: "middleware",
  }),
  server: {
    host: true,
    port: 4321,
    allowedHosts: [".dvk.emergy.cloud"],
  },
  integrations: [devUrlBanner()],
  vite: {
    resolve: {
      alias: {
        "~": path.resolve(__dirname, "./src"),
      },
    },
    server: {
      ...(devUrl && { hmr: { protocol: "wss", clientPort: 443 } }),
    },
  },
});
