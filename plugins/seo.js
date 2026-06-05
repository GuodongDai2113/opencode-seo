// opencode SEO Plugin
// 注入 SEO 脚本和环境变量路径，供 LLM 调用时使用
// Installed by install.ps1 / install.sh into ~/.config/opencode/plugins/seo.js

const homedir = process.env.HOME || process.env.USERPROFILE || "";
const CONFIG = homedir + "/.config/opencode";

export const SeoPlugin = async () => {
  return {
    "shell.env": async (_input, output) => {
      output.env.SEO_SCRIPTS = CONFIG + "/seo-scripts";
      output.env.SEO_SKILLS = CONFIG + "/skills";
      output.env.SEO_DATA = CONFIG + "/seo-data";
      output.env.SEO_SCHEMA = CONFIG + "/seo-schema";
    },
  };
};
