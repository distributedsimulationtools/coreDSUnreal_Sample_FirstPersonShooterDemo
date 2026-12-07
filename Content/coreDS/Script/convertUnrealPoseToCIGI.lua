require("ReferenceLatLongAlt")

function convertUnrealPoseToCIGI(value)
	-- The Entity Position of a local actor. The level is a plane tangent to the Earth at the reference point:
	-- X north, Y east and Z up, in centimeters. CIGI gives the latitude and longitude in degrees and the
	-- altitude in meters
	local north = value['LatitudeXOffset']:toDouble() / 100
	local east = value['LongitudeYOffset']:toDouble() / 100
	local up = value['AltitudeZOffset']:toDouble() / 100

	local x, y, z = EnuToEcef(east, north, up, referenceOffset_Lat, referenceOffset_Long, referenceOffset_Alt)
	local lat, lon, alt = EcefToLLADegree(x, y, z)

	value['LatitudeXOffset']:set(lat)
	value['LongitudeYOffset']:set(lon)
	value['AltitudeZOffset']:set(alt)

	-- The yaw, pitch and roll of the actor are those CIGI wants over the small area of a sample: in degrees,
	-- from north, east and down. CIGI's yaw is from 0 to 360
	if value:exists('Yaw') then
		value['Yaw']:set(value['Yaw']:toDouble() % 360)
	end
end
