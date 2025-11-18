import mongoose from "mongoose";

const rackSchema = new mongoose.Schema({
  name: String,
  location: String,
});

export default mongoose.model("Rack", rackSchema);
