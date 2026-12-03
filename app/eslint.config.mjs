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
        Gedcom: "readonly",
        tags: "writable",        // <-- added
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
      "no-unused-vars": [
        "error",
        {
          vars: "local",
          argsIgnorePattern: "^_",   // <-- added
        },
      ],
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

  {
    files: ["**/js/gedcom.js", "**/js/tags.js"],
    rules: { "no-redeclare": ["error", { builtinGlobals: false }] },
  },
]);