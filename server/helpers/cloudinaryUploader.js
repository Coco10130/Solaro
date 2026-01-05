const cloudinary = require("../lib/cloudinary");

const uploadImage = (fileBuffer, options = {}) => {
  const { folder = "temp", isVideo = false } = options;

  return new Promise((resolve, reject) => {
    const stream = cloudinary.uploader.upload_stream(
      {
        folder,
        resource_type: isVideo ? "video" : "image",
      },
      (error, result) => {
        if (error) return reject(error);
        resolve({
          url: result.secure_url,
          public_id: result.public_id,
        });
      }
    );

    stream.end(fileBuffer);
  });
};

const deleteImage = async (publicId) => {
  try {
    const result = await cloudinary.uploader.destroy(publicId);
    return result;
  } catch (error) {
    console.error("Failed to delete image:", publicId, error);
    throw error;
  }
};

const deleteImages = async (publicIds) => {
  try {
    const result = await cloudinary.api.delete_resources(publicIds);
    console.log("Deleted images:", publicIds);
    return result;
  } catch (error) {
    console.error("Failed to delete images:", error);
    throw error;
  }
};

module.exports = {
  uploadImage,
  deleteImage,
  deleteImages,
};
