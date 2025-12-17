const cloudinary = require("../lib/_Cloudinary");

const uploadImage = (fileBuffer, folder = "general", isVideo = false) => {
  return new Promise((resolve, reject) => {
    const stream = cloudinary.uploader.upload_stream(
      {
        folder,
        resource_type: isVideo ? "video" : "image",
      },
      (error, result) => {
        if (error) return reject(error);
        resolve({ url: result.secure_url, public_id: result.public_id });
      }
    );

    stream.end(fileBuffer);
  });
};

module.exports = { uploadImage };
