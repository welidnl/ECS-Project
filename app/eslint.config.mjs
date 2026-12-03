import js from "@eslint/js";
import globals from "globals";
import { defineConfig } from "eslint/config";

export default defineConfig([
  { ignores: ["resources/**"] },
  {
    files: ["**/*.{js,mjs,cjs}"],
    plugins: { js },
    extends: ["js/recommended"],
    languageOptions: {
      globals: {
        ...globals.browser,
        Vue: "readonly",
        M: "readonly",
        stamboom: "readonly",
        hpccWasm: "readonly",
      },
    },
  },
  {
    files: ["**/*.js"],
    ignores: ["tests/**"],
    languageOptions: { sourceType: "script" },
    rules: {
      "no-unused-vars": ["error", { vars: "local" }],
    },
  },
  {
    files: ["tests/**"],
    languageOptions: {
      sourceType: "commonjs",
      globals: {
        ...globals.node,
        ...globals.jest,
      },
    },
  },
]);