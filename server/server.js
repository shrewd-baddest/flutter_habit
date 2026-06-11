import express, { json } from "express";
import cors from "cors";
import { mongoose } from "mongoose";
import router from "./Authroute.js";
const app = express();
app.use(cors());
app.use(express.json());
app.use(json());
app.use("/api", router);

const PORT = process.env.PORT || 5000;
const MONGO_URI =
  process.env.MONGO_URI ||
  "mongodb+srv://onso_db_user:2214@cluster0.lxkfcma.mongodb.net/?appName=Cluster0";

mongoose
  .connect(MONGO_URI)
  .then(() => {
    console.log("Connected to MongoDB");
  })
  .catch((error) => {
    console.error("Error connecting to MongoDB:", error);
  });

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
