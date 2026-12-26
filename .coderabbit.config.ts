import { defineConfig } from "@coderabbitai/config";

export default defineConfig({
  // この行を消すと、ここに書いていない項目が organization の UI 設定ではなく
  // スキーマ既定値 (profile は chill) に戻る。
  inheritance: true,
  reviews: {
    profile: "assertive",
  },
});
