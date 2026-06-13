const mapMatchHistoryResponse = (match) => ({
  _id: match._id,
  compatibility_data: match.compatibility_data,
  is_saved: match.is_saved,
  created_at: match.created_at,
  updated_at: match.updated_at,
  personA: {
    _id: match.user_id?._id,
    name: match.user_id?.user_name || match.user_id?.full_name,
    image: match.user_id?.user_image,
  },
  personB: match.personB,
});

module.exports = {
  mapMatchHistoryResponse,
};
