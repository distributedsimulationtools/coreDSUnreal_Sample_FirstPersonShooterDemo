require("ReferenceLatLongAlt")

function convertPoseFromCIGIToUnreal(value)
	-- An update without a position has nothing to place
	if not value:exists('EntityPosition') then
		discardUpdate()
		return
	end

	-- The latitude and longitude in degrees and the altitude in meters, to the level: a plane tangent to the
	-- Earth at the reference point, X north, Y east and Z up, in centimeters
	local x, y, z = DegreeLLAToEcef(value['EntityPosition.LatitudeXOffset']:toDouble(),
		value['EntityPosition.LongitudeYOffset']:toDouble(), value['EntityPosition.AltitudeZOffset']:toDouble())
	local east, north, up = EcefToEnu(x, y, z, referenceOffset_Lat, referenceOffset_Long, referenceOffset_Alt)

	value['EntityPosition.LatitudeXOffset']:set(north * 100)
	value['EntityPosition.LongitudeYOffset']:set(east * 100)
	value['EntityPosition.AltitudeZOffset']:set(up * 100)

	-- The yaw, pitch and roll, in degrees from north, east and down, are those of the level over the small
	-- area of a sample: kept as they are
end
