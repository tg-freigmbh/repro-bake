const fs = require("fs");

const input = fs.readFileSync("src/input.txt", "utf8").trim();
const baseResult = fs.readFileSync("../../api/typescript/dist/base-result-id", "utf8").trim();

fs.mkdirSync("dist", { recursive: true });
fs.writeFileSync("dist/report.txt", `app=alpha\ninput=${input}\nbaseResult=${baseResult}\n`);
