import mongoose from "mongoose";

const deviceSchema = new mongoose.Schema({
  name: String,
  type: String,
  rackId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: "Rack",
  },
});

export default mongoose.model("Device", deviceSchema);
