require("__CIGIEntityType")

function FilterCIGIGun(value)
	-- Keeps the entity types starting with 3.1 (life forms), discards everything else
	-- The type comes with the Entity Control and is remembered for the Entity Position updates that follow
	-- (see __CIGIEntityType). An update without a position, or of an entity whose type is not known, is discarded
	local entityType = __CIGIEntityType(value)
	if entityType == nil or not value:exists('EntityPosition') then
		discardUpdate()
		return
	end

	if entityType:find("3.1.", 1, true) ~= 1 then
		discardUpdate()
	end
end
