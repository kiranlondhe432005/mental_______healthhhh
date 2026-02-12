import postgres from "postgres";
import dotenv from "dotenv";
dotenv.config();

const sql = postgres(process.env.DATABASE_URL, {
  ssl: false,
});

console.log("DB connected ✅");

export default sql;
