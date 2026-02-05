const cloudinary = require("../lib/cloudinary.js");

const deleteCloudinaryResource = async (publicId, resourceType = "image") => {
  if (!publicId) return;

  try {
    const result = await cloudinary.uploader.destroy(publicId, {
      resource_type: resourceType,
    });
    console.log(`Cloudinary ${resourceType} deleted:`, result);
  } catch (error) {
    console.error(`Error deleting Cloudinary ${resourceType}:`, error);
  }
};

const getPublicIdFromUrl = (url) => {
  if (!url) return null;

  const match = url.match(
    /\/(?:image|video)\/upload\/(?:v\d+\/)?(.+)\.[^/.]+$/,
  );
  return match ? match[1] : null;
};

module.exports = { deleteCloudinaryResource, getPublicIdFromUrl };
